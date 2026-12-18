Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=135.181.139.185
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599972;
	b=HO+Aw9ZZfKbN0uvNuKKgY0TKWlf/ubo1dNQI6QiwXxpxXQSsGFhlTBRsixf0aeWvxPyO
	 Jw+yfK91cYXEZMoaFjR3wwo3ta2sWVZMX0ja5yyzIf2CySm/3CAJiDbNOq7HSRS0Tuc/1
	 A8ECjb9ge6M5hWjx0EmXQti/Xxr2YKLvzMODrTFl2i6rNvg/mXLvbIkKuEKinvCe+rM6z
	 bune1nch+9/QYzfDbfb8EAXgKCAmGwW5kfuCxZphSMbwfzzCyul/N3Uoshh91/EnERDOF
	 5mE0AgrEDhcbJUpffJ+dC9eExUq8HDlGyJpvT/r2yJfh6wjW9oQ2qAuP4BU31ElLTAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599972;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:To:
	 Cc:Subject:Content-Language:From:Autocrypt:Organization:Content-Type;
	bh=fnDW+lx+oM3oyoTGD/vVpQ/2wPSEhYioxfrB3B8wJhM=;
	b=agIDVP0npeA5qS/+aHNaHKURiEZu9laKbD0vwEHVnGmpesERgp6SC46m/KZGHEnBo9Wm
	 kaUklDtrq1T89CuQtbRLg1KYT42j+UAEcKWFy6Xr11RgR3m0z35Gdkhlii7Oe/nZwxP31
	 cQkyLAkkqLUmkIPGL7dDVruwaSit7mEwLjArRP/rRlCI0dY8FHKkASEVLBlvWsZrMYBGj
	 P0OnLFIf+g0gSZVNnb6/t6+W7+GaKotoi6uktR9PWn42TLYZi+5F4cUWxWHRVYXwY95Ag
	 2Xbo4+n1/l4rP+Z9geIH2sxKHu6IOsaLgzACAfI5IaSV9Viyvr9Y96/P0PdL/RlfrUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e.email;
	spf=pass smtp.mailfrom=e.email;
	dkim=pass header.d=e.email header.i=@e.email header.a=rsa-sha256 header.s=mail3 header.b="Zq/jo09r";
	arc=pass header.oldest-pass=0 smtp.remote-ip=135.181.139.185
Received: from mail3.ecloud.global (mail3.ecloud.global [135.181.139.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFFB606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e.email
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e.email
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=e.email header.i=@e.email header.a=rsa-sha256 header.s=mail3 header.b=Zq/jo09r
Received: from authenticated-user (mail3.ecloud.global [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail3.ecloud.global (Postfix) with ESMTPSA id D6A5B88A77C;
	Fri, 18 Dec 2026 13:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=e.email; s=mail3;
	t=1797599959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	to:to:cc:cc:mime-version:mime-version:content-type:content-type:autocrypt:autocrypt;
	bh=fnDW+lx+oM3oyoTGD/vVpQ/2wPSEhYioxfrB3B8wJhM=;
	b=Zq/jo09rhYchhKU/V0RXk9kdK+IovsHETdGNUrXZDDPSidEnmv2RiSV/bzXB3fLdOCyAkf
	Q7xdM70Ufxq2WY90rwzDJJTJ+KhCQonE8Y1FiH0oBJ+pXXqqhqfsPVY5f45o/MCMJha0fY
	I7zBf/meGvuIeB9rNMTKMI7nV1mW9rs=
ARC-Seal: i=1; a=rsa-sha256; d=e.email; s=mail3; cv=none; t=1797599959;
	b=oZdnSZ9TPvZLJos2ym+ZMZvUdvmdUxMS0kJG3GXHWIJ4kwHW+LuRwF3c9Whr72hS9urbWL
	PoKuu7cBmRLax9MbL/M0sL2+4867FoSw2RBP2zTkzy0Wknu6SRRzbtmIJvc+YS2s5Mn2Wh
	h5pJXEzAn/oJmHBOIdP38ADGYP3/R3o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=e.email;
	s=mail3; t=1797599959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	to:to:cc:cc:mime-version:mime-version:content-type:content-type:autocrypt:autocrypt;
	bh=fnDW+lx+oM3oyoTGD/vVpQ/2wPSEhYioxfrB3B8wJhM=;
	b=DrNBGHbPeenqGPj/KV8F+eAEAyhJ/6BCZIyAE/frpQ5CjNGEjHoxp9hyuxLC4P96nRG/ka
	IyqVjiRU3FFpuxp5ymHvhFVfIxAeGLSBiwe7sXy6TOdxi+Q63V/c+IUyA982t2hGigVEMA
	dehzM550/UeLg3MTGGhpdf8VLxGmTuQ=
ARC-Authentication-Results: i=1;
	mail3.ecloud.global;
	auth=pass smtp.mailfrom=gael@e.email
Message-ID: <c34ae5f1-2e80-4987-bb66-b9a8f0cabfe5@e.email>
Date: Fri, 18 Dec 2026 14:19:14 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Vinod Koul
 <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
 linux-sound@vger.kernel.org
Subject: soundwire: amd: 1 ms command-status timeout breaks TAS2783 firmware
 download when amdgpu probes concurrently
Content-Language: en-US
From: =?UTF-8?Q?Ga=C3=ABl_Duval?= <gael@e.email>
Autocrypt: addr=gael@e.email; keydata=
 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
Organization: e Foundation / Murena
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------REC6w0082ljcV17uGR9HmdAJ"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------REC6w0082ljcV17uGR9HmdAJ
Content-Type: multipart/mixed; boundary="------------1S6bVVG0JoPQvxRL0hCnvaE1";
 protected-headers="v1"; hp="clear"
Message-ID: <c34ae5f1-2e80-4987-bb66-b9a8f0cabfe5@e.email>
Date: Fri, 18 Dec 2026 14:19:14 +0100
MIME-Version: 1.0
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Vinod Koul
 <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
 linux-sound@vger.kernel.org
Subject: soundwire: amd: 1 ms command-status timeout breaks TAS2783 firmware
 download when amdgpu probes concurrently
Content-Language: en-US
From: =?UTF-8?Q?Ga=C3=ABl_Duval?= <gael@e.email>
Autocrypt: addr=gael@e.email; keydata=
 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
Organization: e Foundation / Murena

--------------1S6bVVG0JoPQvxRL0hCnvaE1
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGVsbG8sDQoNCk9uIGFuIEFTVVMgUHJvQXJ0IFBYMTMgKEhONzMwNkVBLCBCSU9TIEhONzMw
NkVBLjMwNyksIHdpdGggYW4gQU1EIFN0cml4DQpIYWxvIHByb2Nlc3NvciBhbmQgYW4gQUNQ
IDEwMjI6MTVlMiAocmV2IDcwKSBydW5uaW5nIHRoZSBzb3VuZHdpcmUtYW1kDQpkcml2ZXIs
IHRoZSBpbnRlcm5hbCBzcGVha2VycyBhcmUgc2lsZW50IGFmdGVyIG1vc3QgY29sZCBib290
cy4gVGhlDQprZXJuZWwgaXMgRGViaWFuIDcuMy40K2RlYjEzLWFtZDY0Lg0KDQpPbmUgb2Yg
dGhlIHR3byBUQVMyNzgzIGFtcGxpZmllcnMgb24gbGluayAxIGZhaWxzIGl0cyBmaXJtd2Fy
ZSBkb3dubG9hZC4NCkl0IGlzIGFsd2F5cyB0aGUgYW1wbGlmaWVyIGF0IHNkdzowOjE6MDEw
MjowMDAwOjAxOmIuDQoNCkZhaWxpbmcgYm9vdCAobW9ub3RvbmljIHRpbWVzdGFtcHMpOg0K
DQpbNS42NjAwMTVdIHNuZF9wY2lfcHMgMDAwMDpjNDowMC41OiBlbmFibGluZyBkZXZpY2Ug
KDAwMDAgLT4gMDAwMikNCls3LjY2NDAyM10gYW1kZ3B1IDAwMDA6YzQ6MDAuMDogUnVudGlt
ZSBQTSBub3QgYXZhaWxhYmxlDQpbNy42NjQzMzhdIGFtZF9zZHdfbWFuYWdlci4xOiBTRFcx
IGNtZCBzdGF0dXMgcmV0cnkgZmFpbGVkDQpbNy42NjQ0ODFdIGFtZF9zZHdfbWFuYWdlci4x
OiBjb21tYW5kIHRpbWVvdXQgZm9yIFNsYXZlIDENCls3LjY2NDcyNl0gMDE6YjogRlcgZG93
bmxvYWQgZmFpbGVkOiAtMTEwDQpbNy42NjQ4NDhdIDAxOmI6IGZ3IHdpdGggbm8gZmlsZXMN
Cls3LjY2NDk2N10gYW1kX3Nkd19tYW5hZ2VyLjE6IFNEVzEgbWFuYWdlciBpcyBpbiBiYWQg
c3RhdGUNCls5LjY4ODAzN10gMDE6YjogZXJyb3IgcGxheWJhY2sgd2l0aG91dCBmdyBkb3du
bG9hZA0KDQooUHJlZml4ZXMgc2hvcnRlbmVkIHRvIGZpdCB0aGUgbWFpbDogImFtZF9zZHdf
bWFuYWdlci4xIiBzdGFuZHMgZm9yDQoiYW1kX3Nkd19tYW5hZ2VyIGFtZF9zZHdfbWFuYWdl
ci4xIiwgIjAxOmIiIGZvciAic2xhdmUtdGFzMjc4Mw0Kc2R3OjA6MTowMTAyOjAwMDA6MDE6
YiIuIEZ1bGwgZG1lc2cgYXZhaWxhYmxlIG9uIHJlcXVlc3QuKQ0KDQpUaGUgY29yZSBhbHNv
IGxvZ3MgInRyZiBvbiBTbGF2ZSAxIGZhaWxlZDotMTEwIiBkdXJpbmcgdGhlIGZpcm13YXJl
DQp3cml0ZTogd3JpdGUgYWRkciA4MDg4IGNvdW50IDMyNjMyLCBvciBpbiBzb21lIGJvb3Rz
IGFkZHIgODEwOCBjb3VudA0KNjkwNC4NCg0KT2JzZXJ2YXRpb25zOg0KDQotIFRoZSB0aW1l
b3V0IGxhbmRzIHdpdGhpbiAwLjMgbXMgYWZ0ZXIgYW1kZ3B1IGxvZ3MgIlJ1bnRpbWUgUE0g
bm90DQogICBhdmFpbGFibGUiLCB0aGUgZW5kIG9mIGFtZGdwdV9kZXZpY2VfaW5pdCgpLiBU
aGlzIGhlbGQgb24gZXZlcnkNCiAgIGZhaWxpbmcgYm9vdCB3ZSByZWNvcmRlZC4NCi0gYW1k
X21hbmFnZXIuYyBwb2xscyB0aGUgY29tbWFuZCBzdGF0dXMgd2l0aCByZWFkbF9wb2xsX3Rp
bWVvdXQoKSwNCiAgIHVzaW5nIEFDUF9ERUxBWV9VUyAoMTAgwrVzKSBhbmQgQU1EX1NEV19U
SU1FT1VUICgxMDAwIMK1cykuIEFueSBzdGFsbA0KICAgbG9uZ2VyIHRoYW4gMSBtcyBhdCB0
aGUgZW5kIG9mIHRoZSBhbWRncHUgcHJvYmUgZXhjZWVkcyB0aGlzDQogICBidWRnZXQgd2hp
bGUgdGhlIGFtcGxpZmllciBmaXJtd2FyZSBkb3dubG9hZCBpcyBzdGlsbCBpbiBmbGlnaHQg
b24NCiAgIGxpbmsgMS4NCi0gRnJlcXVlbmN5OiAxMSBmYWlsdXJlcyBvdXQgb2YgMTMgY29s
ZCBib290cy4NCi0gV29ya2Fyb3VuZDogc29mdGRlcCBzbmRfcGNpX3BzIHByZTogYW1kZ3B1
IG1ha2VzIHRoZSBBQ1AgcHJvYmUNCiAgIHN0YXJ0IGFib3V0IDIwIG1zIGFmdGVyIGFtZGdw
dSBoYXMgZmluaXNoZWQuIFdpdGggaXQsIHdlIHNhdyAwDQogICBmYWlsdXJlcyBpbiA2IGNv
bGQgYm9vdHMsIGFuZCBib3RoIGFtcGxpZmllcnMgbG9hZGVkIHRoZWlyIGZpcm13YXJlDQog
ICBldmVyeSB0aW1lLg0KLSBSZWJpbmRpbmcgdGhlIGFtcGxpZmllcnMgYW5kIHRoZSBBQ1Ag
YWZ0ZXIgYm9vdCBhbHNvIHJlY292ZXJzIHRoZQ0KICAgc291bmQuDQotIFdlIGZvdW5kIG5v
IHJlbGF0ZWQgZml4IGluIHRoZSBoaXN0b3J5IG9mDQogICBkcml2ZXJzL3NvdW5kd2lyZS9h
bWRfbWFuYWdlci5jLCBzb3VuZC9zb2MvY29kZWNzL3RhczI3ODMtc2R3LmMgb3INCiAgIHNv
dW5kL3NvYy9hbWQvcHMvcGNpLXBzLmMgdXAgdG8gdjcuMy4NCi0gVGhpcyBpcyBkaWZmZXJl
bnQgZnJvbSBidWd6aWxsYSAyMjE3OTgsIHdoaWNoIHJlcG9ydHMgc2lsZW50DQogICBzcGVh
a2VycyBhZnRlciBzMmlkbGUgb24gdGhlIHNhbWUgbGFwdG9wLg0KDQpXb3VsZCBhIGxvbmdl
ciBjb21tYW5kLXN0YXR1cyB0aW1lb3V0LCBvciBhIHJldHJ5IG9mIHRoZSB0cmFuc2ZlciBh
ZnRlcg0KYSB0aW1lb3V0LCBiZSBhY2NlcHRhYmxlPyBGb3IgZXhhbXBsZSwgYSByZXRyeSBp
biB0aGUgVEFTMjc4MyBmaXJtd2FyZQ0KZG93bmxvYWQgcGF0aC4gV2UgY2FuIHRlc3QgcGF0
Y2hlcyBvbiB0aGlzIG1hY2hpbmUgYW5kIHByb3ZpZGUgZnVsbA0KZG1lc2cgb3V0cHV0Lg0K
DQpUaGFua3MsDQpHYcOrbCBEdXZhbA0KDQotLSANCkNFTyBNVVJFTkEgaHR0cHM6Ly9tdXJl
bmEuY29tIC0gUHJlc2lkZW50IEUgRk9VTkRBVElPTiBodHRwczovL2UuZm91bmRhdGlvbg0K
Rm91bmRlcjogL2UvT1MgMjAxNyAtIFVsdGVvIDIwMDYgLSBNYW5kcmFrZSBMaW51eCAxOTk4
DQpQR1AgUHVibGljIGtleTogRUFGNCA2OUZEIEE2NDcgMDJERCA2RjZBIDExQzQgMUI4QSAw
MDU5IDEwREMgMkYxNw0K

--------------1S6bVVG0JoPQvxRL0hCnvaE1--

--------------REC6w0082ljcV17uGR9HmdAJ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEE6vRp/aZHAt1vahHEG4oAWRDcLxcFAmslMtMFAwAAAAAACgkQG4oAWRDcLxdR
bQ//dd9wSsdaVhBr0OYnfNyZy1PIUFIWZCnuAtv4y6iUg2DZgdhJAlHX74XWzm175cS58JT2y5WE
fxvamV/KpHkFXf9dlq0vmfnKxwFkncpnit3SOKC4IU+WstlCIzgjjSSgkcUY5rkRnmDFro6k/wpT
spLxFDTXDzgu90Y5tk11i9JoRDIB9J9PmBnDp7mfuUQ43lVlrN/ePo5OfDDQcW6cI09zSH9gFtjW
H24JVTvj8cVtsswXkpdBg1vQrP2Au5QtHcHRH7x6Dy4QJ19qb52YYKTuDcuynDBRT9SgAjtlDH+9
gjIX2FYeaXQuQwlSVn8tc/ypnDeWGFR093Zd8lk54P+qY4TCVNGXZHoTeNaa55mDFF0q6nvq9qDu
i4ibn3tX5Q8LH2P8Y8XqU45R7NJF7b5WWTbTP5VWu1GMOfUs5Sa6QNa0yrLOgeWoAOMH4LyJ3s33
a12XSjp5egoEsGOEFTElPLUV1HZtA2iL3aZuYQiVPHRtBqv97KtMFik+e0A7kNq4gyOymbGAVp/S
mISkhsYjHMUf/Ut0Y/fq9CWgE4qmYmSRPr8ANqwenWL9yCr4SzaWyYDyCuUIXbHcxeY49gAyDdIq
Gq/xkF89Bu3YNLgb++PUQkTAr2h1Y48DBJMe+Jvs5+1QRNtk2+h/9FZjSpan+L2ytIKoWkc8mX0g
AYc=
=qMLW
-----END PGP SIGNATURE-----

--------------REC6w0082ljcV17uGR9HmdAJ--
