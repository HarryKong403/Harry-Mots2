//
//  objWrapper.m
//  MiddlePages
//
//  Created by Ashani Sinha on 9/2/24.
//

#import <Foundation/Foundation.h>
#include "OpenBCIManager.hpp"
#include <iostream>
#include <vector>
#include "/Users/ashanisinha/Downloads/brainflow-master/cpp_package/src/inc/board_shim.h"
#include "/Users/ashanisinha/Downloads/brainflow-master/src/board_controller/inc/brainflow_input_params.h"
#include "/Users/ashanisinha/Downloads/brainflow-master/cpp_package/src/inc/data_filter.h"
#include "/Users/ashanisinha/Downloads/brainflow-master/src/utils/inc/brainflow_exception.h"

@implementation cppWrapper : NSObject //Object for the library

struct BrainFlowInputParams params;
int board_id = static_cast<int>(BoardIds::SYNTHETIC_BOARD);
BoardShim board(board_id, params);


- (void) SwiftCPPEnable_dev_board_logger { //after object is created, call these fns
    BoardShim::enable_dev_board_logger();
}

- (void) SwiftCPP_prepare_session {
    board.prepare_session();
}

- (void) SwiftCPP_start_stream {
    board.start_stream();
}

- (void) SwiftCPP_log_message {
    BoardShim::log_message(static_cast<int>(LogLevels::LEVEL_INFO), "Stream started.");
}

- (void) SwiftCPP_get_board_data {
    board.get_board_data();
}

- (void) SwiftCPP_stop_stream {
    board.stop_stream();
}

- (void) SwiftCPP_release_session {
    board.release_session();
}

- (void) SwiftCPP_is_prepared {
    board.is_prepared();
}

@end
