
function yangi_normal = diffuzer(n,tang1,tang2,solid_angle)



sin_theta = sqrt(rand)*sin(solid_angle);
cos_theta = sqrt(1-sin_theta*sin_theta);

%random in plane angle
psi = rand*2*pi;

% three vector components
a = sin_theta*cos(psi);
b = sin_theta*sin(psi);
c = cos_theta;

% multiply by corresponding directions

v1 = zeros(1, length(tang1));
for i = 1:length(tang1)
    v1(i) = a * tang1(i);
end


v2 = zeros(1, length(tang2));
for i = 1:length(tang2)
    v2(i) = b * tang2(i);
end

v3 = zeros(1, length(n));
for i = 1:length(n)
    v3(i) = c * n(i);
end

yangi_normal = v1+v2+v3;

