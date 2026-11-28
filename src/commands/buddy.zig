const std = @import("std");

const cecilia = @import("../cecilia.zig");
const Session = cecilia.Session;
const protobuf = cecilia.protobuf;
const templates = cecilia.templates;

pub fn GetBuddyDataCsReq(session: Session(.GetBuddyDataCsReq)) !void {
    var buddy_list_buffer: [templates.BuddyBase.table.count]protobuf.gen.BuddyInfo = undefined;

    return session.respond(.{
        .buddy_list = protobuf.pack.buddyList(&buddy_list_buffer),
    });
}
