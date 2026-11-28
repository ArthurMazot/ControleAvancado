function [ vr ] = qrot( q , v )
%QROT Summary of this function goes here
%   Detailed explanation goes here

qc  = qconj(q);

qv  = v2q(v);

qvr = qtimes( qtimes( q , qv ) , qc  );

vr  = q2v(qvr);

end

