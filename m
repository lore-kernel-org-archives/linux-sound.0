Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361833;
	b=wp6u60BAZZ7tq4eO2kSlPB9m8FVglk1vgIYCqeJ2CsrPYeFij8cXtuMe6Wj6sGpaETQq
	 /fzdtja6gNT1giFz98FVyEAJBFAXbGMw3j28MsSKEY2coSTClsevaFsSWEP1/QKWHrTSk
	 7/yX423/+9lP6c3K2tEMsBbRxZSs8+dHFF71gzab5aSoia/iL4p9sm/xq66lQTMrcgQpS
	 lnOdFqHs77+Yn9cTCu8pbpobFiU1Bjanyrn0eVU2hpTmGRcsa1uXYKss97T0cWoQFlv7t
	 uIZyiD8kGQJLjgBIJT8HqOmQQFi9Av7AwwzyPj94NkNk/cAyxJkqKxqOskCdCA5lN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361833;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:
	 Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=tn4215rOyW3cfgivkQrc5JT0/DXbK46wG3gOltSj4SI=;
	b=131kviSznlVOazDc/KsKVWvz/ZY4MsXRWdZtytfVHfciD0Fdck4qafEnhFYY+jvYtgBO
	 chTUQJo5CIz0uTulDfJaZVcYYM79ygbDv5vWx+QbgVlxQzV1vRQFjXQdwmQv9jyqjR3fO
	 WBFNl9KS+LTEg/vF6INNE+aiY0FxNDFRPyEnezRUc5V8emL5XPda9ddvDeM7cgpMt1QGQ
	 B4+c7Q/chBCAP68IPf6Toc1l8dd8mvWzZ5o0pgHTWw2KV4+LUgZm9QSZjW4vSnm2dlVld
	 EluYZ3pkNUX8A8E/wv92w6uWLjFp1eH6nI7HYyR5NOG5PnshpIvOnoB+It+p5k30k2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=DTpC6Hb0;
	arc=none smtp.remote-ip=198.252.153.129
Received: from mx1.riseup.net (mx1.riseup.net [198.252.153.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9257B606A31D;
	Tue, 15 Dec 2026 19:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9257B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=DTpC6Hb0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1797361826; bh=tn4215rOyW3cfgivkQrc5JT0/DXbK46wG3gOltSj4SI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DTpC6Hb0NoT490ftnyFIAc4sJXYMvwmVUHUKHZe38VqrYBWl9ee16rSwbuBhJ0ghb
	 mM7H71iQ5MZUXamqPblJrOD/CrcRWAr2G8Gf91U5r0vp2FFbhMJ61X/8sVZOp9psic
	 8Pl0onamC3hUPojEjMYf+xxT0ycxcKkIGC322WkQ=
Received: from fews03-sea.riseup.net (fews03-sea-pn.riseup.net [10.0.1.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1.riseup.net (Postfix) with ESMTPS id 4jpmpT5Q2LzDqHx;
	Tue, 15 Dec 2026 19:10:25 +0000 (UTC)
X-Riseup-User-ID: 145C77BC4017720E051D5F8BFAED51E1F667A6C8313B13AC1F857AE866043ADF
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews03-sea.riseup.net (Postfix) with ESMTPSA id 4jpmpS1D33z1y56;
	Tue, 15 Dec 2026 19:10:23 +0000 (UTC)
Message-ID: <1a15111b-e729-42e0-8804-4ec76856f01e@riseup.net>
Date: Tue, 15 Dec 2026 19:10:21 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
To: Mark Brown <broonie@kernel.org>,
 Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
 <179725844634.34690.16732836913049756560.b4-ty@b4>
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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
In-Reply-To: <179725844634.34690.16732836913049756560.b4-ty@b4>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------rP0SQC16neztDgZFxJVjE9ML"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------rP0SQC16neztDgZFxJVjE9ML
Content-Type: multipart/mixed; boundary="------------o5POMdUb0yFbO0c0fEPM90I8";
 protected-headers="v1"; hp="clear"
Message-ID: <1a15111b-e729-42e0-8804-4ec76856f01e@riseup.net>
Date: Tue, 15 Dec 2026 19:10:21 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
To: Mark Brown <broonie@kernel.org>,
 Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
 <179725844634.34690.16732836913049756560.b4-ty@b4>
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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
In-Reply-To: <179725844634.34690.16732836913049756560.b4-ty@b4>

--------------o5POMdUb0yFbO0c0fEPM90I8
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

VGhhbmsgeW91LCBNYXJrIQ0KDQotIFJhZmFlbA0KDQpPbiAxMi8xNC8yNiAyOjI3IFBNLCBN
YXJrIEJyb3duIHdyb3RlOg0KPiBPbiBXZWQsIDA5IERlYyAyMDI2IDExOjIxOjI3ICswMDAw
LCBDaGFybGVzIEtlZXBheCB3cm90ZToNCj4+IEFTb0M6IHdtODczMTogUG93ZXIgYmxvY2tz
IGJlZm9yZSBBQ1RJVkUgYW5kIE9VVFBEDQo+IA0KPiBBcHBsaWVkIHRvDQo+IA0KPiAgICAg
aHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvYnJvb25p
ZS9zb3VuZC5naXQgZm9yLTcuNQ0KPiANCj4gVGhhbmtzIQ0KPiANCj4gWzEvMV0gQVNvQzog
d204NzMxOiBQb3dlciBibG9ja3MgYmVmb3JlIEFDVElWRSBhbmQgT1VUUEQNCj4gICAgICAg
IGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvYnJvb25pZS9zb3VuZC9jLzY5MTA0YTBjNWMxYg0K
PiANCj4gQWxsIGJlaW5nIHdlbGwgdGhpcyBtZWFucyB0aGF0IGl0IHdpbGwgYmUgaW50ZWdy
YXRlZCBpbnRvIHRoZSBsaW51eC1uZXh0DQo+IHRyZWUgKHVzdWFsbHkgc29tZXRpbWUgaW4g
dGhlIG5leHQgMjQgaG91cnMpIGFuZCBzZW50IHRvIExpbnVzIGR1cmluZw0KPiB0aGUgbmV4
dCBtZXJnZSB3aW5kb3cgKG9yIHNvb25lciBpZiBpdCBpcyBhIGJ1ZyBmaXgpLCBob3dldmVy
IGlmDQo+IHByb2JsZW1zIGFyZSBkaXNjb3ZlcmVkIHRoZW4gdGhlIHBhdGNoIG1heSBiZSBk
cm9wcGVkIG9yIHJldmVydGVkLg0KPiANCj4gWW91IG1heSBnZXQgZnVydGhlciBlLW1haWxz
IHJlc3VsdGluZyBmcm9tIGF1dG9tYXRlZCBvciBtYW51YWwgdGVzdGluZw0KPiBhbmQgcmV2
aWV3IG9mIHRoZSB0cmVlLCBwbGVhc2UgZW5nYWdlIHdpdGggcGVvcGxlIHJlcG9ydGluZyBw
cm9ibGVtcyBhbmQNCj4gc2VuZCBmb2xsb3d1cCBwYXRjaGVzIGFkZHJlc3NpbmcgYW55IGlz
c3VlcyB0aGF0IGFyZSByZXBvcnRlZCBpZiBuZWVkZWQuDQo+IA0KPiBJZiBhbnkgdXBkYXRl
cyBhcmUgcmVxdWlyZWQgb3IgeW91IGFyZSBzdWJtaXR0aW5nIGZ1cnRoZXIgY2hhbmdlcyB0
aGV5DQo+IHNob3VsZCBiZSBzZW50IGFzIGluY3JlbWVudGFsIHVwZGF0ZXMgYWdhaW5zdCBj
dXJyZW50IGdpdCwgZXhpc3RpbmcNCj4gcGF0Y2hlcyB3aWxsIG5vdCBiZSByZXBsYWNlZC4N
Cj4gDQo+IFBsZWFzZSBhZGQgYW55IHJlbGV2YW50IGxpc3RzIGFuZCBtYWludGFpbmVycyB0
byB0aGUgQ0NzIHdoZW4gcmVwbHlpbmcNCj4gdG8gdGhpcyBtYWlsLg0KPiANCj4gVGhhbmtz
LA0KPiBNYXJrDQo+IA0KDQo=

--------------o5POMdUb0yFbO0c0fEPM90I8--

--------------rP0SQC16neztDgZFxJVjE9ML
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEhwy1rTUmyiCmsezSosoy7GG8TlwFAmshkJ4FAwAAAAAACgkQosoy7GG8Tlyd
eg/8DQdwiI4tkEsscanx3ELtVTcef/jG3L5Oauc1YRtjPAJVY9rfKfBliI7cYLWs3QFW+XnizOxb
aYSGV344Zs9W4R9grxACkgCkI5p5O5F952xjeOYrirp2xkR+GRWvQcyDJGJMvmuz8GF+gN2AMGqf
0/36qTlFzNCJhCajVwJtg1k1MM19LlsUovWr/DqzNLuf3Mb4cDum9XdGjBUzNIfRY8bDGd3e/F6+
qYEjk4+CYvAwk5oLgEfzGUmM2EVMv/WQLfdWv0PQfekNPhe9egJrt0opgvZTunmYPNPaOhaWoylD
u4CfCtrp8A44esCKj44FRLHKPkaEpjAJA9Q7uZwQ/oIy/y1FsHPi+/4j3IH1o7MpAdQ3f1rWZuvY
2PUJN3HuwBIstIra6MI1E1r9tSJG9ncgKnl3W46Y0IbIW27qiDpEclgNhB5z4c5Rrkmh8C32jF6f
G5f1Po9kREywHKalGP+uCsBGiYCc+upYz4wXXsJiyEB8HxVCz6Y8rruqeIkfWAqEsqcb+AAmUrcJ
bmzJ09Rj2NZmG+DBFHswH38EmWfZip5RMdTwAoQ2n4xEL08XlDU+FopqB2VTneWUCGJ8F91YVA8Z
VKr/TX/dY7pj0p3r8P7i5e8Tq6iqs0VmgdsztHPuxWiyQEbfA9YxOig/fravV9ND4mAWvM9Nsvxk
dB4=
=yO8R
-----END PGP SIGNATURE-----

--------------rP0SQC16neztDgZFxJVjE9ML--
