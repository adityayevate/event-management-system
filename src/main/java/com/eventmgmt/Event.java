package com.eventmgmt;

import java.io.Serializable;

public class Event implements Serializable {
    private static final long serialVersionUID = 1L;
    private final int id;
    private final String name;
    private final String date;
    private final String location;
    private int attendees;

    public Event(int id, String name, String date, String location) {
        this.id = id;
        this.name = name;
        this.date = date;
        this.location = location;
        this.attendees = 0;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getDate() { return date; }
    public String getLocation() { return location; }
    public int getAttendees() { return attendees; }

    public synchronized void register() {
        this.attendees++;
    }

    @Override
    public String toString() {
        return id + " - " + name + " (" + date + ") @ " + location + " [" + attendees + " attending]";
    }
}
