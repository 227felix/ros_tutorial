#include <ros/ros.h>
#include <moveit/move_group_interface/move_group_interface.h>

int main(int argc, char** argv)
{
	ros::init(argc, argv, "test");

	ros::NodeHandle nh;
	ros::AsyncSpinner spinner(1);
  	spinner.start();

	moveit::planning_interface::MoveGroupInterface move_group("arm");

	move_group.setNamedTarget("extended");
	move_group.move();

	std::vector<double> joint_values = move_group.getCurrentJointValues();


	joint_values[0] = -0.7;
	joint_values[1] = -3.8;
	joint_values[2] = 0.9;
	joint_values[3] = 5.5;
	joint_values[4] = 0.7;
	joint_values[5] = 1.6;
	move_group.setJointValueTarget(joint_values);
	move_group.move();


	joint_values[0] = -1.5;
	joint_values[1] = -3.9;
	joint_values[2] = 1.4;
	joint_values[3] = 5.3;
	joint_values[4] = 1.4;
	joint_values[5] = 1.2;
	move_group.setJointValueTarget(joint_values);
	move_group.move();
	printf("test\n");


	// geometry_msgs::PoseStamped target_pose;
	// target_pose.header.frame_id = "table-top";
	// target_pose.pose.position.x = 2.0;
	// target_pose.pose.position.y = 

	
	// target_pose.pose.orientation.w = 1.0;
	// target_pose.pose.orientation.x = 0.0;
	// target_pose.pose.orientation.y = 0.0;
	// target_pose.pose.orientation.z = 0.0;



}
