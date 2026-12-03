const std = @import("std");

const zinni = @import("../zinni.zig");
const Session = zinni.Session;
const protobuf = zinni.protobuf;
const templates = zinni.templates;

pub fn GetBuddyDataCsReq(session: Session(.GetBuddyDataCsReq)) !void {
    var buddy_list_buffer: [templates.BuddyBase.table.count]protobuf.gen.BuddyInfo = undefined;

    return session.respond(.{
        .buddy_list = protobuf.pack.buddyList(&buddy_list_buffer),
    });
}
