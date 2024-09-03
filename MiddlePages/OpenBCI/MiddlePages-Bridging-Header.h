//
//  Use this file to import your target's public headers that you would like to expose to Swift.
//

#import <Foundation/Foundation.h>


//write all functions to expose
@interface cppWrapper : NSObject
- (void) SwiftCPPEnable_dev_board_logger;
- (void) SwiftCPP_prepare_session;
- (void) SwiftCPPEnable_dev_board_logger;
- (void) SwiftCPP_start_stream;
- (void) SwiftCPP_log_message;
- (void) SwiftCPP_get_board_data;
- (void) SwiftCPP_stop_stream;
- (void) SwiftCPP_release_session;
- (void) SwiftCPP_is_prepared;
@end

