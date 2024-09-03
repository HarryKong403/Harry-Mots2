//
//  OpenBCIManager.cpp
//  MiddlePages
//
//  Created by Ashani Sinha on 7/28/24.
//

#include "OpenBCIManager.hpp"
#include <iostream>
#include <vector>
#include "/Users/ashanisinha/Downloads/brainflow-master/cpp_package/src/inc/board_shim.h"
#include "/Users/ashanisinha/Downloads/brainflow-master/src/board_controller/inc/brainflow_input_params.h"
#include "/Users/ashanisinha/Downloads/brainflow-master/cpp_package/src/inc/data_filter.h"
#include "/Users/ashanisinha/Downloads/brainflow-master/src/utils/inc/brainflow_exception.h"

using namespace std;

class OpenBCIManager {
public:
    void getBoardStatus() {
        struct BrainFlowInputParams params;
        
        int board_id = static_cast<int>(BoardIds::SYNTHETIC_BOARD);
        BoardShim board(board_id, params);

        try {
            BoardShim::enable_dev_board_logger(); //func to expose
            cout << "Using the synthetic board for data acquisition." << endl;
            board.prepare_session(); // func to expose
            cout << "Board session prepared." << endl;

            cout << "Starting timed data acquisition..." << endl;
            board.start_stream(); // func to expose
            BoardShim::log_message(static_cast<int>(LogLevels::LEVEL_INFO), "Stream started."); // func to expose

            BrainFlowArray<double, 2> data = board.get_board_data(); // func  to expose
            board.stop_stream(); // func to expose
            cout << "Stream stopped." << endl;

            board.release_session(); // func to expose
            cout << "Board session released." << endl;

            cout << "Data acquisition completed." << endl;
          
            }
        catch (const BrainFlowException& err) {
            cerr << "An error occurred: " << err.what() << endl;
            if (board.is_prepared()) { // func to expose
                board.release_session(); // func to expose
            }
        }
    }
};
