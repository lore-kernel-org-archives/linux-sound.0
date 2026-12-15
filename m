Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361660;
	b=VufM37p6shDCp9/Yt3ZTzd4c+Vx/iti6INfSNgBfC+L/wCrPR+k0ARE7x2sGfFVnlc/t
	 6C3y/g8IDc9rMf1yaRpDW4hyYNW7tQVqsOaYyZgR2rJfeCcmejOcCA0KKN5BzrvWq4s8W
	 WyVfmbgzyeiWrWaM4Qt0ed0/hI5trpaEuA5Wz7Q1nHp3MC3JdBFW+ci1gjnBaVEzRDXBX
	 inQsudbF0HTgTLIvlSNAeR2ltmGIDASRMyWFabdHBYZwKYH81GzOd4hjrlFdbbOGInrZ7
	 6Ds2BqUqRJMumbfnObJki+0hRjgIpnprk2fg9Mwm408oTQRz9mUVmMV/9tZ6A+VyiJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361660;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:
	 Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=fa9XlLwyYRbvkK2mzZJ1Jc6MqlK8pgFZrAvxZO1s2W8=;
	b=OjNvkW0LrLvHoGwjRDB22OBE1QhemhIxbWLkDCXShctMR1m1t8ccZ8vfDCxdBGH04Ysh
	 bDN/80nkjqmrTUWXs4QX1E/g6HXf3+fDgBH9gql8qXiY6EradYEdYl/XKxF1OMvsAgvIA
	 5ITi1y09xLE5MCL1VZlCjPRSu29Weo4npTvRloSX0pPCB5vVQxg0W/5VqFwi5CHg6Gzzb
	 QYR6FHTsOSebgABWfTYsIj93HCwro0HGfksgVU0nM+auzYREGSBTHSfU977oXS03npOaf
	 hDyTVoHmH6eQMAZoZxa76QTwe77B55bx82dY3YVX+DQGp/Ege+Ne4TGU+HOnhRbqiVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=EQBq3Ujd;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE13606A327;
	Tue, 15 Dec 2026 19:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE13606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=EQBq3Ujd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1797361653; bh=fa9XlLwyYRbvkK2mzZJ1Jc6MqlK8pgFZrAvxZO1s2W8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=EQBq3UjdGOkS7EvvpmXw4/JU/XcZOaJ/oeR6zKZqCxkxihqKt48O1h9mUKK6WdDOz
	 MhRCHHvdz3gVjyR6Hdh1qhyQit8zVkiH3XJbkHqkbkVY7c2nPL1lPmUxByhtsD+uqe
	 6qiXpiKll7AreQruhjnI3/IMu/T/Km/ecc8LuGsw=
Received: from fews03-sea.riseup.net (fews03-sea-pn.riseup.net [10.0.1.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jpml93wGcz9t9j;
	Tue, 15 Dec 2026 19:07:33 +0000 (UTC)
X-Riseup-User-ID: 3C5E492BA5DCC01B4B1F8D3AACB603BF93696C3FDB785DD3D1213088F66C09A1
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews03-sea.riseup.net (Postfix) with ESMTPSA id 4jpml76ZW5z1y16;
	Tue, 15 Dec 2026 19:07:31 +0000 (UTC)
Message-ID: <8b571724-9abf-4650-badd-8cc68e649871@riseup.net>
Date: Tue, 15 Dec 2026 19:07:18 +0000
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
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
 <axlCcWKwd2vSnWhe@opensource.cirrus.com>
 <0e537849-8aac-4cbd-ad2d-d8777670edfc@sirena.org.uk>
 <0e537849-8aac-4cbd-ad2d-d8777670edfc@sirena.org.uk>
 <372124e9-3c2d-4cc5-afeb-5fba4a5d32fa@riseup.net>
 <ax+9WuRG1FSVbjiX@opensource.cirrus.com>
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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
In-Reply-To: <ax+9WuRG1FSVbjiX@opensource.cirrus.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------0inI2eKIsQNsPiC1M4k5S422"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------0inI2eKIsQNsPiC1M4k5S422
Content-Type: multipart/mixed; boundary="------------2MGBYU1BpaYGfe0N4nK0TjIr";
 protected-headers="v1"; hp="clear"
Message-ID: <8b571724-9abf-4650-badd-8cc68e649871@riseup.net>
Date: Tue, 15 Dec 2026 19:07:18 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
 <axlCcWKwd2vSnWhe@opensource.cirrus.com>
 <0e537849-8aac-4cbd-ad2d-d8777670edfc@sirena.org.uk>
 <0e537849-8aac-4cbd-ad2d-d8777670edfc@sirena.org.uk>
 <372124e9-3c2d-4cc5-afeb-5fba4a5d32fa@riseup.net>
 <ax+9WuRG1FSVbjiX@opensource.cirrus.com>
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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
In-Reply-To: <ax+9WuRG1FSVbjiX@opensource.cirrus.com>

--------------2MGBYU1BpaYGfe0N4nK0TjIr
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

VGhhbmtzIGZvciBhbGwgdGhlIHN1cHBvcnQsIENoYXJsZXMuDQoNCktpbmQgcmVnYXJkcywN
ClJhZmFlbCBEaW5peg0KDQpPbiAxMi8xNC8yNiA5OjU2IEFNLCBDaGFybGVzIEtlZXBheCB3
cm90ZToNCj4gT24gU2F0LCBEZWMgMTIsIDIwMjYgYXQgMTI6MjM6NDlBTSArMDAwMCwgUmFm
YWVsIERpbml6IHdyb3RlOg0KPj4gT24gV2VkLCBEZWMgMDksIDIwMjYgYXQgMTI6MjA6MTdQ
TSArMDAwMCwgTWFyayBCcm93biB3cm90ZToNCj4+PiBPbiBXZWQsIERlYyAwOSwgMjAyNiBh
dCAxMTo1ODo0MUFNICswMDAwLCBDaGFybGVzIEtlZXBheCB3cm90ZToNCj4+Pj4gUHJvYmFi
bHkgYSBiaXQgb2YgYSBxdWVzdGlvbiBpZiBvbmUgd2FudHMgdGhlIGNvbnZlcnRlcnMgdG8g
cG93ZXINCj4+Pj4gdXAgaW4gdGhhdCBjYXNlIGFzIHdlbGwsIHNpbmNlIEkgZ3Vlc3MgaXQg
bWlnaHQgd2VsbCBtYWtlIHNlbnNlDQo+Pj4+IHRvIHN0YXJ0IGEgY2FwdHVyZSBmcm9tIHRo
ZSBsaW5lIGJ5cGFzcyBjYXNlLg0KPj4+DQo+Pj4+IEluIHdoaWNoIGNhc2UgdGhlIENvbnZl
cnRlcnMgUG93ZXIgd2lkZ2V0IHByb2JhYmx5IG5lZWRzIGxpbmtlZA0KPj4+PiB0byBPdXRw
dXQgTWl4ZXIgdG9vLiBCdXQgbGV0IG1lIGtub3cgd2hhdCB5b3UgdGhpbmsuDQo+Pj4NCj4+
PiBJIGRvbid0IHN1cGVyIGNhcmUgYnV0IHRoZSBjYXB0dXJlIGFuZCBieXBhc3MgY2FzZSBk
b2VzIHNvdW5kIGxpa2UgYQ0KPj4+IHBsYXVzaWJsZSB0aGluZyB5b3UgbWlnaHQgd2FudCB0
byBkbyAocmVjb3JkIGFuZCBtb25pdG9yKS4NCj4+DQo+PiBTbyBJJ2QgbGVhdmUgdGhlIHJv
dXRlcyBhcyB0aGV5IGFyZS4gVGhlIGJ5cGFzcyBpcyBhbmFsb2cgYW5kIGRvZXNuJ3QNCj4+
IG5lZWQgdGhlIGludGVyZmFjZTsgdGhlIGRyaXZlciBuZXZlciBzZXQgQUNUSVZFIGZvciBp
dCBiZWZvcmUgZWl0aGVyLg0KPj4gTGlua2luZyBBQ1RJVkUgYWxvbmUgdG8gdGhlIE91dHB1
dCBNaXhlciB3b3VsZCBicmluZyBiYWNrIHRoZSBwcm9ibGVtDQo+PiB0aGlzIHBhdGNoIGZp
eGVzOiB3aXRoIHRoZSBieXBhc3Mgb24sIEFDVElWRSB3b3VsZCBiZSBzZXQgd2hpbGUgdGhl
DQo+PiBjb252ZXJ0ZXJzIGFyZSBkb3duLCBhbmQgYSBjYXB0dXJlIHN0YXJ0ZWQgbGF0ZXIg
d291bGQgcG93ZXIgdGhlIEFEQw0KPj4gYW5kIERBQyB3aXRoIEFDVElWRSBhbHJlYWR5IHNl
dC4gTGlua2luZyBib3RoIEFDVElWRSBhbmQgQ29udmVydGVycw0KPj4gUG93ZXIgdG8gdGhl
IE91dHB1dCBNaXhlciB3b3VsZCBiZSBjb3JyZWN0LCBidXQgaXQga2VlcHMgYm90aA0KPj4g
Y29udmVydGVycyBwb3dlcmVkIHdoZW5ldmVyIG9ubHkgdGhlIGJ5cGFzcyBpcyBpbiB1c2Us
IGFuZCBhIGNhcHR1cmUNCj4+IGJyaW5ncyB0aGVtIHVwIGluIHRoZSByaWdodCBvcmRlciBh
bnl3YXkuDQo+Pg0KPj4gVGVzdGVkLWJ5OiBSYWZhZWwgRGluaXogPHJhZmFlbEByaXNldXAu
bmV0Pg0KPiANCj4gVGhhbmsgeW91IGZvciB0ZXN0aW5nLiBJdCBpcyBhIGdvb2QgcG9pbnQg
dGhhdCB0aGUgZHJpdmVyIGRpZG4ndA0KPiBzZXQgQUNUSVZFIGZvciB0aGUgYnlwYXNzIGJl
Zm9yZSwgc28gbGV0cyBzdGljayB3aXRoIGl0Lg0KPiANCj4gVGhhbmtzLA0KPiBDaGFybGVz
DQoNCg==

--------------2MGBYU1BpaYGfe0N4nK0TjIr--

--------------0inI2eKIsQNsPiC1M4k5S422
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEhwy1rTUmyiCmsezSosoy7GG8TlwFAmshj+cFAwAAAAAACgkQosoy7GG8Tlw/
SA/8CeutT8AjgUa8TLqI5Lij97aHCmZ2D5PHIcf5nI9LDLjZd8XR6LlXMDkChvmK4wwSywXeBUQC
vtOZv76AZS4IgtHPKZiSzVFEK2OLmjOeuxEGcrzW+vgkBfiPeTfPptrMk5omKQ0XKGg2W9sUZsf5
XL2hQmTKip4c+eWkQFvWnwsIntO9VGplQGZ28VObdiPlgufYUgq/zN8XItJSbKhmpau4K1hW0IH3
e3bVBHwh+41oUiB8ci73Pad+lxL4L8Gum9pNoeFT8/a1N1Svg4ZerC+ONVNE0uBK3Yn1f4PXp8el
I+3VJ9T6dVmhOU7mK+nVO04PBywThL+/h3yOtxEkPfwwb8KJBq2fOjX0d1aDt7OzWg4ki7kQtCy+
UxGD13Qm5TZA94JD6AP1CjCOEfBzI0GfSfoDkOPyKU0GXNHxztwimHmIOxRKSBR4oJrQ2spDlbtU
JFrjEWdZDb0Yi/qCTvmndGOsPqX8Dzzf5Mz+cKIWtwQGjt8xjEJN5fNqbtkTVRRF/mgOLT4XuOix
w5dkdpqLZCGeTUnLuqSMiX5EdQLmc8U+189ooj0BRp+qMgTnups8wBn5t359Sv0kaALMQ4AVl3YX
49iCZOm9ugvSW19bofHBKUnhEAfGq+Oro3D3fcuMAmGY7SBlCYiSMBa35bUHvXR9JJoceoSHKtjO
60E=
=pKAc
-----END PGP SIGNATURE-----

--------------0inI2eKIsQNsPiC1M4k5S422--
