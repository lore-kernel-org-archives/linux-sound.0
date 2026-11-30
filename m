Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067440;
	b=dhrz5+pVfoth2b4K8DLik497E5xwRLcxthGSbEer+hdS2G5xwIkO/eyYZ71Dcd73baT+
	 sgTkbPXdh+UJsDmKLRPRmNzgvZwtN/7rXggrMoxFizwt1zHl83ZD/tICisl2/yJ77i/ax
	 Ep+g0n+i7ZvrElvnl8n0koufAus+BKZwIzH97gcszGkp0mjeFhuJwLU8rhHrWCmaLfJ3e
	 eNdFZMg8eOM8eXFC6NUMet+7khJCWlJTzDwIyWbwmh7l6TPpEgkC5bm1ZQmnfSmDYCdXY
	 R7dCIyeULqcWrkQnzaKI75R0qyMffATZcdjolQNHRPsbLuP+kJRXwHijbgbL2BKqvxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067440;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:
	 Message-ID:Date:MIME-Version:To:Cc:References:Subject:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=fBzAj5/L7NYvPaC6e5i1+qNALFofs/mnUOQwhWX7/bc=;
	b=R0Go9oybvPHCSUUCOct6Y0ZCh+55P4CkYKKErodzV+RhOmtVkctbX60G8pWcrtOeMelr
	 59PuVQsbcSMBiL/d69bw5kjpnEbR5aKjrLDtgSL0b4jKxCT/iFq6aTnrc61RAQatFgvvs
	 lXIKp5XaiXjz0JcqpZxgljjNQmDQjHNhDevI4hHghpdXvRvKEkNWE6ZPeO/Ut09vqK7mO
	 M1Oc4Dj5Hg51MIRq1bSFRBfc4T0xs48cvVgPKDvFGQGpTVlf1SyAWjixtGIcXK8RU/LBw
	 IENFk+IEZ4DyNVkQ2pUPeN/KXRaAkqB3MMGZF1p5IUUK6iYTgwlRbUkshEgJ6q+vq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=b03vkZcH;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E2D606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 19:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E2D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=b03vkZcH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1796067433; bh=fBzAj5/L7NYvPaC6e5i1+qNALFofs/mnUOQwhWX7/bc=;
	h=Date:To:Cc:References:Subject:From:In-Reply-To:From;
	b=b03vkZcHbepmXLk+s/DQ6PMHqljLfj0bWZcTgMKcwQzu0c05+92YlMt6apzZOpF7w
	 1VR2BiXwTKjhF8kYL00LqvyShhE11ENyBNn5rdate0ZIqByi9ie2gdoNt4b8PtV+ZQ
	 vTzpYvaNXyhIUUwXCqwsGbZUcraXVK1rHGPNaVV8=
Received: from fews04-sea.riseup.net (fews04-sea-pn.riseup.net [10.0.1.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jdZ6K3rztz9sdh;
	Mon, 30 Nov 2026 19:37:13 +0000 (UTC)
X-Riseup-User-ID: 7B14D70109C8BAB3682CADF3283F9C2F3F7A0D68250FB5F81EC0ED56E0204800
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews04-sea.riseup.net (Postfix) with ESMTPSA id 4jdZ6H49PCz5vk5;
	Mon, 30 Nov 2026 19:37:11 +0000 (UTC)
Message-ID: <5924cb8e-783b-43ab-8427-bb274883a12e@riseup.net>
Date: Mon, 30 Nov 2026 19:37:08 +0000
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
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
 <aw1PzssG7zIoJ0dy@opensource.cirrus.com>
 <aw1PzssG7zIoJ0dy@opensource.cirrus.com>
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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
In-Reply-To: <aw1PzssG7zIoJ0dy@opensource.cirrus.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------U4Jcp5uJ93srT72LUhKv11bg"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------U4Jcp5uJ93srT72LUhKv11bg
Content-Type: multipart/mixed; boundary="------------o21bNpo7QamfHyUH00l3KCTq";
 protected-headers="v1"
From: Rafael Diniz <rafael@riseup.net>
To: ckeepax@opensource.cirrus.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Message-ID: <5924cb8e-783b-43ab-8427-bb274883a12e@riseup.net>
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
 <aw1PzssG7zIoJ0dy@opensource.cirrus.com>
 <aw1PzssG7zIoJ0dy@opensource.cirrus.com>
In-Reply-To: <aw1PzssG7zIoJ0dy@opensource.cirrus.com>

--------------o21bNpo7QamfHyUH00l3KCTq
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMTA6Mjg6MzBBTSArMDAwMCwgQ2hhcmxlcyBLZWVw
YXggd3JvdGU6DQo+IERvbid0IHlvdSBzdGlsbCBoYXZlIGEgZGlmZmVyZW50IHNlcXVlbmNl
IGZyb20gdGhlIGRhdGFzaGVldA0KPiBoZXJlLg0KDQpZZXMsIHlvdSdyZSByaWdodC4gU3Vw
cGxpZXMgY29tZSBmaXJzdCBpbiB0aGUgREFQTSBwb3dlci11cCBvcmRlciwgc28NCkFDVElW
RSB3ZW50IG9uIHN0cmFpZ2h0IGFmdGVyIHRoZSBjb252ZXJ0ZXJzLCBhaGVhZCBvZiB0aGUg
bWljIGJpYXMsDQp0aGUgb3V0cHV0IG1peGVyIChPVVRQRCkgYW5kIHRoZSBsaW5lIGlucHV0
LiBNeSB0cmFjZSBtaXNzZWQgaXQgYmVjYXVzZQ0Kb24gdGhpcyBjYXJkIHRoZSBsaW5lIGlu
cHV0IGlzIHBvd2VyZWQgYWxsIHRoZSB0aW1lLCBhbmQgbm90aGluZyBoZXJlDQp1c2VzIHRo
ZSBtaWMuDQoNClRoZSBvdXRwdXQgbWl4ZXIgY29tZXMgYmVmb3JlIHRoZSBsaW5lIGlucHV0
IGluIHRoYXQgb3JkZXIsIHNvIG1vdmluZw0KQUNUSVZFIGFsb25lIGNhbid0IHB1dCBpdCBi
ZXR3ZWVuIHRoZW0uIHY0IG1vdmVzIE9VVFBEIGZyb20gdGhlIG91dHB1dA0KbWl4ZXIgdG8g
YW4gb3V0cHV0IGRyaXZlciB3aWRnZXQsIHdoaWNoIERBUE0gcG93ZXJzIGxhc3QuIEFDVElW
RSBpcyBzZXQNCmluIHRoZSBBREMncyBQT1NUX1BNVSBmb3IgY2FwdHVyZSAoYWZ0ZXIgdGhl
IG1pYyBhbmQgbGluZSBpbnB1dHMpIGFuZA0KaW4gdGhlIG91dHB1dCBkcml2ZXIncyBQUkVf
UE1VIGZvciBwbGF5YmFjayAoanVzdCBiZWZvcmUgT1VUUEQpLiBUaGUNCkRBQyBzZXRzIGl0
IHdoZW4gdGhlIG91dHB1dHMgYXJlIGFscmVhZHkgdXAgZm9yIHRoZSBsaW5lIGJ5cGFzcy4g
SXQgaXMNCnN0aWxsIGNsZWFyZWQgZnJvbSB0aGUgY29udmVydGVyIHN1cHBseSdzIFBSRV9Q
TUQsIGFmdGVyIGV2ZXJ5dGhpbmcNCmVsc2UgaGFzIGdvbmUgZG93biwgc28gdGhlIGlzc3Vl
IHdpdGggT1VUX0RSVnMgcG93ZXJpbmcgZG93biBhZnRlciB0aGUNCkFEQyBkb2Vzbid0IGFy
aXNlLg0KDQpJJ2xsIHJlLXJ1biB0aGUgcmVnaXN0ZXIgdHJhY2UgYW5kIHRoZSByZXN0YXJ0
IHRlc3Qgb24gdGhlIGhhcmR3YXJlDQp3aXRoIHY0IGJlZm9yZSBzZW5kaW5nIGl0Lg0KDQpU
aGFua3MsDQpSYWZhZWwNCg==

--------------o21bNpo7QamfHyUH00l3KCTq--

--------------U4Jcp5uJ93srT72LUhKv11bg
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEhwy1rTUmyiCmsezSosoy7GG8TlwFAmsN0GUFAwAAAAAACgkQosoy7GG8Tlwh
uw/+Jy2HflFiZXOIs+TfwiYR8pU/dh7n1kssb1vmv9tyI9rx2QgG0tDECef198V6+EYUzTznENcX
luINFjuIoHp2qTmNrvSyWtgPJbuksBjK04LtV3bQVnbasYXkGoNiXGV037+nzaaD0fti01/UV/81
w4qVb3IrV9/xcGdMJ6QWVgAyaiDvS4Eydcc60RYKKh65OchQzosLO0Fm9DsI/nofuOrBjHEvXyNE
aYxq9Tbm94OCZZNFWmcZmA1lw8Ja581SzvsR3vFK3Ujz/P0GPAiu6Ny7ANmsFhwySrMi7hZL3LjA
KWhMKpwqzuGE1mL5TqqMGkgS1g2e/BvCNFMWllascDDZlENtYl7pRl2kxRjQrUw50B0oJKO3VvvW
2Udf0Pl6KR1E/XHBwttwEj+vzWRRdWvlPaKmm0/lhOo/moo7USw5CMtGT1+FPwu1+yH50ea2xLTp
Tdm+E+KNquHXkRGJw3TkmXm26mVash1OcT1+hF5nvqMojpA4U4kilZuAWxbtll/Q9955MwEJrh+5
yQ2pw60dSD30S+/Pyn5gUFs2kG0kQJESuebCaC7FD16gLIiZhlmHgn7BFCOR0xaLcSeZusCkiFxL
q5ZBiGpjREgnxJREK7FT29wlZVVo9+BpCNVuoiCieVsvdfOxpOiiR5Rrka99pKSYFurLeIdgXSUm
3bg=
=4xFb
-----END PGP SIGNATURE-----

--------------U4Jcp5uJ93srT72LUhKv11bg--
