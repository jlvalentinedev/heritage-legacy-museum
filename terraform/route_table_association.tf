
# Route Table Association
# The Heritage & Legacy Museum

resource "aws_route_table_association" "museum_public_association" {
  subnet_id      = aws_subnet.museum_public_subnet.id
  route_table_id = aws_route_table.museum_public_route_table.id
}
