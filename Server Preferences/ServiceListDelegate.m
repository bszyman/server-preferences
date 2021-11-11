//
//  ServiceListDelegate.m
//  Server Preferences
//
//  Created by Ben Szymanski on 11/7/21.
//

#import "ServiceListDelegate.h"

@interface ServiceListDelegate ()

@property (weak) IBOutlet NSTreeController *treeController;

@end

@implementation ServiceListDelegate

- (BOOL)outlineView:(NSOutlineView *)outlineView
        isGroupItem:(id)item
{
    NSTreeNode *treeNode = (NSTreeNode *)item;
    BOOL isLeaf = [[treeNode.representedObject valueForKey:@"isLeaf"] boolValue];
    
    return !isLeaf;
}

- (BOOL)outlineView:(NSOutlineView *)outlineView
   shouldSelectItem:(id)item
{
    NSTreeNode *treeNode = (NSTreeNode *)item;
    BOOL isLeaf = [[treeNode.representedObject valueForKey:@"isLeaf"] boolValue];
    
    return isLeaf;
}

- (BOOL)outlineView:(NSOutlineView *)outlineView
   shouldExpandItem:(id)item
{
    NSTreeNode *treeNode = (NSTreeNode *)item;
    BOOL isLeaf = [[treeNode.representedObject valueForKey:@"isLeaf"] boolValue];
    
    return !isLeaf;
}

- (void)outlineViewSelectionDidChange:(NSNotification *)notification
{
    NSLog(@"selection change");
    NSTreeNode *selectedNode = [self.treeController.selectedObjects objectAtIndex:0];
    NSString *title = [selectedNode.representedObject valueForKey:@"moduleTitle"];
    NSString *key = [selectedNode.representedObject valueForKey:@"moduleKey"];
    NSLog(@"%@", title);
    
    [[NSNotificationCenter defaultCenter] postNotificationName:@"changedSidebarNavigation"
                                                        object:self
                                                      userInfo:@{@"navigationTitle": title, @"key": key}];
}

- (NSView *)outlineView:(NSOutlineView *)outlineView
     viewForTableColumn:(NSTableColumn *)tableColumn
                   item:(id)item
{
    NSTreeNode *treeNode = (NSTreeNode *)item;
    
    if (treeNode.childNodes.count > 0) {
        return [outlineView makeViewWithIdentifier:@"HeaderCell" owner:self];
    } else {
        return [outlineView makeViewWithIdentifier:@"DataCell" owner:self];
    }
}

@end
