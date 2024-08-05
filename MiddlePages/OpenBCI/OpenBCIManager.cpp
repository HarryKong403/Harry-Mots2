////
////  OpenBCIManager.cpp
////  MiddlePages
////
////  Created by Ashani Sinha on 7/28/24.
////
//
//#include "OpenBCIManager.hpp"
//#include <iostream>
//#include <vector>
//#include "/Users/ashanisinha/Downloads/brainflow-master/cpp_package/src/inc/board_shim.h"
//#include "/Users/ashanisinha/Downloads/brainflow-master/src/board_controller/inc/brainflow_input_params.h"
//#include "/Users/ashanisinha/Downloads/brainflow-master/cpp_package/src/inc/data_filter.h"
//#include "/Users/ashanisinha/Downloads/brainflow-master/src/utils/inc/brainflow_exception.h"
//
//using namespace std;
//
//class OpenBCIManager {
//public:
//    void getBoardStatus() {
//        struct BrainFlowInputParams params;
//        params.mac_address = "d0:50:d1:e5:96:c5";
//        
//        int board_id = static_cast<int>(BoardIds::GANGLION_BOARD);
//        BoardShim board(board_id, params);
//
//        try {
//            BoardShim::enable_dev_board_logger();
//            cout << "Connecting to the board with MAC address: " << params.mac_address << endl;
//            board.prepare_session();
//            cout << "Board session prepared." << endl;
//
//            cout << "Starting timed data acquisition..." << endl;
//            board.start_stream();
//            BoardShim::log_message(static_cast<int>(LogLevels::LEVEL_INFO), "Stream started.");
//            
//           BrainFlowArray<double, 2> data = board.get_board_data();
//            board.stop_stream();
//            cout << "Stream stopped." << endl;
//
//            board.release_session();
//            cout << "Board session released." << endl;
//
//            cout << "Data acquisition completed." << endl;
//            
//            // For simplicity, just print the battery data
//            int battery_channel = BoardShim::get_battery_channel(board_id);
//            cout << endl;
//        } catch (const BrainFlowException& err) {
//            cerr << "An error occurred: " << err.what() << endl;
//            if (board.is_prepared()) {
//                board.release_session();
//            }
//        }
//    }
//};
