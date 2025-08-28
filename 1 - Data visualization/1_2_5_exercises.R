library(tidyverse)
library(palmerpenguins)

print('1 - how many rows are in penguins? How many columns?')

print('By running the code glimpse(penguins), we find that it has rows: 344 and columns: 8')
glimpse(penguins)
# rows: 344, columns: 8

print('----//----//----//----//----//----//----//----//----')

print('2 - What does the bill_depth_mm variable in the penguins data frame describe? Read the help for ?penguins to find out.')

?penguins

print('after running the code above we can find this:')
print('bill_depth_mm - a number denoting bill depth (millimeters)')


print('----//----//----//----//----//----//----//----//----')
print('3 - Make a scatterplot of bill_depth_mm vs. bill_length_mm. That is, make a
scatterplot with bill_depth_mm on the y-axis and bill_length_mm on the x-axis.
Describe the relationship between these two variables.')

ggplot(
  data = penguins,
  mapping = aes(x = bill_length_mm, y = bill_depth_mm)
) +
  geom_point()

print('I don\'t see an immediate relation between those 2 variables, we might need to
investigate further. The scatterplot is not clear.')


print('----//----//----//----//----//----//----//----//----')
print('4 - What happens if you make a scatterplot of species vs. bill_depth_mm? What
might be a better choice of geom?')

ggplot(
  data = penguins,
  mapping = aes(x = bill_depth_mm, y = species)
) +
  geom_point()

print('In this case, because one of the variables is categorical, we will see lines with
data, so for each specie we will see some observations, and from the plot we can
see that Adelie has a wide range of bill depth, while Gentoo usually has smaller
bill depth.')

print('----//----//----//----//----//----//----//----//----')
print('5 - Why does the following give an error and how would you fix it?')

ggplot(data = penguins) + 
  geom_point()

print('I believe it happens because we didn\'t tell how the relation should be created,
so there are a bunch of columns and R has no way of knowing which ones should be
included in the plot. We can fix that by explicing which ones we\'d like to see
in the plot.')

ggplot(data = penguins) + 
  geom_point(aes(x = bill_depth_mm, y = species))

print('----//----//----//----//----//----//----//----//----')
print('6 - What does the na.rm argument do in geom_point()? What is the default value of the argument? Create a scatterplot where you successfully use this argument set to TRUE.')

print('na.rm -> If FALSE, the default, missing values are removed with a warning. If TRUE, missing values are silently removed.')

ggplot(data = penguins) + 
  geom_point(aes(x = bill_depth_mm, y = species), na.rm = TRUE)

?geom_point

print('7 - Add the following caption to the plot you made in the previous exercise: “Data come from the palmerpenguins package.” Hint: Take a look at the documentation for labs().')

ggplot(data = penguins) + 
  geom_point(aes(x = bill_depth_mm, y = species))+
  labs(caption = 'Data come from the palmerpenguins package.')
