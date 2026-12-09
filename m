Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805377;
	b=4JnG7KCDe2iWW/EXV2kVse+bFXwd31SlRRSlm3ASn1MSQfyQ7weyBbGNrWChUZkNvf8K
	 4TAox1eh9bYCw/ESqkHbB+WR2yU0PcGNRuklNGMP3hvT8UjJRgpQJ2c9kQLDlLvizYCAX
	 iNoBPvmX82IqxgZH+VK2Afz3mTJfyVu+dx/heESmZs7Mnjk6PJcBacK6cu5TTydQCIjHn
	 3tYyrzei3b9H3VyixPhbvcD7xB88193uAtPoUysRI22wz47X1L5rAb6JsfL2fuoGOf35n
	 uu9dgOTFO2jEWNDHbwaxaZEw0U4exGNjIiZ09T+mpZ4OdSA9ch5F8Y70DUJ6lD02sQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805377;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:
	 Message-ID:Date:MIME-Version:To:Cc:Subject:Content-Language:From:
	 Autocrypt:Content-Type;
	bh=MbC6tU3i++FIQxMkKboy6FO6jdIWlW2iy+xV4E6ZCJU=;
	b=T4rGhmhHSnY11ZJaMZ4ffVMiV2dv7lQHN6Qv90ndQEIgxC31WtVpFrk1Iu0NVWh+6zqp
	 uNkdg+d0rdQxOVvwQq1L+30OTkB4gaGKaMl0W6c3dibSlLeUwysHeMrZpBK+PpPn8ywal
	 MsdNUh7+OUZ0TOWx5x8WCy8e0MbNFDTNixuBN0KR6F3fY8T9SHSog8cdg3K0WtqvQsV9A
	 hBZl1qhAsRBqZZEsC4Ggm1t0GdTJkvkFqjIC3k5cLiqO9zvSEmk3x6qjq/6LZqKsPzAGG
	 /UOBL9EXE0LEd3s8XVBN8IT3RFu1MLf6r2k19ry+zPgMJkPPVeJYtpZQZM5a55G47+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=D060C4xR;
	arc=none smtp.remote-ip=198.252.153.129
Received: from mx1.riseup.net (mx1.riseup.net [198.252.153.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C49606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 08:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=D060C4xR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1796805370; bh=MbC6tU3i++FIQxMkKboy6FO6jdIWlW2iy+xV4E6ZCJU=;
	h=Date:To:Cc:Subject:From:From;
	b=D060C4xRkU6qlAXWiF4Xn6WBezkeq4PDO3xTNjmUlODaAjjRtX/4b/LDUVnTfqcFt
	 1SJ/jbnRODt+qPlb5g6HhfZyBAXRilZ3nmuNvcFUwzF45FKesZp1TtlwS8LtZ1vYwD
	 YI8NYDMJJ4vLDq2aE9BZcpF1dGmnYRl8Oapwln7U=
Received: from fews01-sea.riseup.net (fews01-sea-pn.riseup.net [10.0.1.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1.riseup.net (Postfix) with ESMTPS id 4jkq1P5WwvzDqMQ;
	Wed,  9 Dec 2026 08:36:09 +0000 (UTC)
X-Riseup-User-ID: B6506E39CECE4FE9348645E931A1ED7CDD9143C9C7633253A6ED59B9F9265CA6
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews01-sea.riseup.net (Postfix) with ESMTPSA id 4jkq1M5ts4z1xn5;
	Wed,  9 Dec 2026 08:36:07 +0000 (UTC)
Message-ID: <72a19ef5-fcf0-40ab-a58a-ab861bd6c0a1@riseup.net>
Date: Wed, 9 Dec 2026 08:36:05 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: ckeepax@opensource.cirrus.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v5] ASoC: wm8731: activate the interface after the inputs,
 before the outputs
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ksHeds45DO5lnlJ8LDFRVNmv"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ksHeds45DO5lnlJ8LDFRVNmv
Content-Type: multipart/mixed; boundary="------------dwqNhX9c23KNfJoVATgDPqjG";
 protected-headers="v1"; hp="clear"
Message-ID: <72a19ef5-fcf0-40ab-a58a-ab861bd6c0a1@riseup.net>
Date: Wed, 9 Dec 2026 08:36:05 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: ckeepax@opensource.cirrus.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v5] ASoC: wm8731: activate the interface after the inputs,
 before the outputs
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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

--------------dwqNhX9c23KNfJoVATgDPqjG
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGkgQ2hhcmxlcywNCg0KVGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IFdlIGNhbiB1c2Ug
b25fdmFsL29mZl92YWwgdG8gY29udHJvbCB0aGUgUEQgYml0cyByYXRoZXINCj4gdGhhbiBu
ZWVkaW5nIGEgY2FsbGJhY2suDQoNCkFncmVlZCwgSSdsbCB1c2Ugb25fdmFsL29mZl92YWwg
Zm9yIEFEQ1BEL0RBQ1BELg0KDQo+IEkgd2FzIGV4cGVjdGluZyBBQ1RJVkUgdG8gYmUgY2xl
YXJlZCByaWdodCBhZnRlciBPVVRQRCwgaXMgdGhlcmUNCj4gYSByZWFzb24gZm9yIHRoaXMg
c2VxdWVuY2UNCg0KTm8gZ29vZCByZWFzb24gd2hlbiBub3RoaW5nIGlzIGNhcHR1cmluZzsg
aXQgc2hvdWxkIGJlIGNsZWFyZWQgcmlnaHQgDQphZnRlciBPVVRQRCB0aGVuLiBTZWUgYmVs
b3cgZm9yIHRoZSBjYXNlIHdpdGggY2FwdHVyZSBzdGlsbCBydW5uaW5nLg0KDQo+IFdvdWxk
IGl0IGJlIHNpbXBsZXIgdG8ganVzdCBoYXZlIHRoZSBPdXRwdXRzIHdpZGdldCBqdXN0IGhh
bmRsZSBib3RoDQo+IE9VVFBEIGFuZCBBQ1RJVkUNCg0KSSBkb24ndCB0aGluayBpdCBjYW4g
ZG8gaXQgYWxvbmUuIEFDVElWRSB0dXJucyBvbiB0aGUgZGlnaXRhbCBpbnRlcmZhY2UgDQpm
b3IgYm90aCBkaXJlY3Rpb25zLCBhbmQgYSBjYXB0dXJlLW9ubHkgc3RyZWFtIG5ldmVyIHBv
d2VycyBPdXRwdXRzLiANClRyYWNlZCBvbiB0aGUgYm9hcmQsIGxpbmUtaW4gY2FwdHVyZSBn
b2VzIE9TQywgQURDL0RBQywgTElORUlOUEQsIA0KQUNUSVZFLCBhbmQgT1VUUEQgaXMgbmV2
ZXIgd3JpdHRlbi4gU28gY2FwdHVyZSBzdGlsbCBuZWVkcyB0aGUgQURDIHRvIA0Kc2V0IEFD
VElWRS4gVGhlIGxpbmUgYnlwYXNzIGlzIHRoZSBvcHBvc2l0ZSBjYXNlOiB3aXRoIG9ubHkg
dGhlIGJ5cGFzcyANCm9uLCBPdXRwdXRzIGNvbWVzIHVwIHdoaWxlIHRoZSBjb252ZXJ0ZXJz
IGFyZSBkb3duLCBhbmQgQUNUSVZFIGhhcyB0byANCnN0YXkgY2xlYXIuDQoNClBvd2VyLWRv
d24gaGFzIHRoZSBzYW1lIGxpbWl0LiBXaGVuIHBsYXliYWNrIHN0b3BzIHdoaWxlIGNhcHR1
cmUga2VlcHMgDQpydW5uaW5nLCBPdXRwdXRzIGNhbid0IGNsZWFyIEFDVElWRTogd2l0aCB0
aGUgY29kZWMgYXMgY2xvY2sgcHJvdmlkZXIsIA0KY2xlYXJpbmcgQUNUSVZFIHVuZGVyIGEg
cnVubmluZyBjYXB0dXJlIHN3YXBwZWQgdGhlIGNhcHR1cmUgY2hhbm5lbHMgaW4gDQozOCBv
ZiA1MiBjeWNsZXMgaGVyZS4NCg0KU28gaW4gdjYgQUNUSVZFIGlzIGNsZWFyZWQgcmlnaHQg
YWZ0ZXIgT1VUUEQgd2hlbiBub3RoaW5nIGlzIGNhcHR1cmluZywgDQphbmQgYWZ0ZXIgdGhl
IEFEQyBvdGhlcndpc2UsIHdoaWNoIG1ha2VzIHBvd2VyLWRvd24gdGhlIGludmVyc2Ugb2Yg
DQpwb3dlci11cC4gVGhlIGNvbnZlcnRlcnMnIFBEIGJpdHMgbW92ZSB0byBvbl92YWwvb2Zm
X3ZhbCwgYW5kIHRoZWlyIA0KY2FsbGJhY2sgZ29lcy4NCg0KcHM6IEknbSBhbHdheXMgdGVz
dGluZyB0aGUgcGF0Y2hlcyBpbiB0aGUgYWN0dWFsIHJhZGlvIGhhcmR3YXJlIHdoaWNoIA0K
Y29udGFpbnMgdGhlIHdtODczMS4NCg0KVGhhbmtzLA0KUmFmYWVsDQo=

--------------dwqNhX9c23KNfJoVATgDPqjG--

--------------ksHeds45DO5lnlJ8LDFRVNmv
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEhwy1rTUmyiCmsezSosoy7GG8TlwFAmsZEvYFAwAAAAAACgkQosoy7GG8TlwS
Bg/9H3ojFzApy+B/okErIaGqzSSxdCY4Y+RTBNoouUz73hQIBSPq7I1jcmbWmi09ySgk3Rp4BLdp
GdPfqU5Owfvr1JCKy1dZlxRBQyV/isTAJ6yiREY0isGCtH18cuqAFn0aV4SQX4HwpN9HCVCNUATv
QFWdtYDWMJ40Fl4073nOAZYM4jcf10mMECZ2QYAZeE8Mi9WI4mWO+6MIV7W49HfOsibgP/VYl0sr
48gk7XHXM87eUXw6d8tJNwRJaf9u+OpfoY5mhtQ7ic6u4E8mfTrWzYMXQreJ00zxx7CB8Mtijuxu
rIkLOweV/JpMUp7t0IUFiDBhv+isThnL6jDoUKhr9BMxFD17I+YFiR0pWR4cPTDbURmPrl14lEof
9Ugm0w3Cds9hjdCqnw5Sf+RRihvW1FTyk1OSFYaAxg3kquS9izkPkryEVtpdXDk+kcnCLDPtrv8G
xIihePblbjZC/nmUVhzhqYgUej7Ifv/ScLyr4HUkFZE9X/O9bhs5KNlk0Acy6wtpc1LCBMaHqChs
/u5tdou6eCTGIxMwyLnja9789zaAe/8bYIn2+H+9CH7Jjw/JIrOZyd2jjxetA5gwKMt03/L0creZ
QaZF0Y/Qr79C9k6348E91ekSXco1sxtkmI7xNqIZUcjQSintZaRVpaqayxDIbgSXqHcBvKp8ePR3
UYw=
=0mmn
-----END PGP SIGNATURE-----

--------------ksHeds45DO5lnlJ8LDFRVNmv--
