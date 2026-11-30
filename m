Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067472;
	b=De7hoFToZdYJ6JRYjn8/qBHtJl9MZaooAq26vt8Gnnx6uws0KCVq4Przws1ftH4lTbto
	 wOUz1GFY/BL9Xi8t5u8BrhWzjuPXWZTs2Nh70pS+rgEzECZ19NY3s1B94IpExd3Sy0bWl
	 BW/A7rWt6XUpxhjvyfnp6ee2zwtwcBHBiHDOfZiJz8vIhokWm9NJZW+6Jm9DyTuoRo7cf
	 06aLfmciaStYs9L82uftuXkUgjNFbNMaw06aB756A/WXs5bF6LXF3TnsyX+36gS1Xc/Hc
	 yMtp/MmtpNxj2ii7RVcizo5RbzrXBNggnxlUlklkbxREbm4B+7YAxlrWhmMnmlSPyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067472;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:
	 Message-ID:Date:MIME-Version:To:Cc:References:Subject:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=y6+dzagFg4PW3d0vgUN69DkPxaMTYYk9T4AgduXebk4=;
	b=abraQTvnOv7UCQjMgpKzj1mAEtDeI5E+Nt8XO9p9GvdYzXhNcHCo4/NwJkKDbMA3rGzx
	 QOlMkWJ1uY6FiH1f3kXUXSLjTWtjHL0WWF7953NSVfVRPTx634w3N5qZ5THM12mS3BLek
	 LwKzYNsvvcsxhcmCqTWWh5tbd/bnwH1vlk7TfH2UjBA0nGgu6mAzBCrpDrBT2jDv/WKAz
	 1aFWA/R+3XAepbXgtK+h1h7VkrETulhy9xnS8RD54qrmyf3pr8c5/kioY7AoT59MPAg9f
	 3ngk+qxyA7KreeZmNjGqmG1fy8R4Qf0O8gpecgTcT/VgE1ifpj/E9gTnGk4/xzPH1Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b="d7GJnD6/";
	arc=none smtp.remote-ip=198.252.153.129
Received: from mx1.riseup.net (mx1.riseup.net [198.252.153.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69891606A32A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 19:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69891606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=d7GJnD6/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1796067465; bh=y6+dzagFg4PW3d0vgUN69DkPxaMTYYk9T4AgduXebk4=;
	h=Date:To:Cc:References:Subject:From:In-Reply-To:From;
	b=d7GJnD6/Q9R3wdUMZWzT8dxTIotpN3a+/w5OZUJQHXWAAFgRC11rRTHy2wbN82v12
	 5vt0/tNx6/sKNDfmyDeToB5GHt9cbpRYW3eB1fr4KV6yzXKDowspliyt4K6gcosr/k
	 iv4+gmQe3vCSduFdAvpc17appis+gjQG6argucQ4=
Received: from fews04-sea.riseup.net (fews04-sea-pn.riseup.net [10.0.1.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1.riseup.net (Postfix) with ESMTPS id 4jdZ6x4YlRzDq7p;
	Mon, 30 Nov 2026 19:37:45 +0000 (UTC)
X-Riseup-User-ID: 5B4ED6E50B09ADE5E6E376DED74145399D2CA571F694178E10C0A3EC13781108
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews04-sea.riseup.net (Postfix) with ESMTPSA id 4jdZ6t6mg7z5vZB;
	Mon, 30 Nov 2026 19:37:42 +0000 (UTC)
Message-ID: <1878b017-ec80-49a0-bec1-140b7c406048@riseup.net>
Date: Mon, 30 Nov 2026 19:37:40 +0000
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
 <179605768224.253439.5326941105161680687.b4-review@b4>
 <aw2u+KhmKu9nAALH@opensource.cirrus.com>
 <a0cfee28-a634-4f02-8c4b-ee66fdc04471@sirena.org.uk>
 <aw20WPpJ7P8Ew0AY@opensource.cirrus.com>
 <aw20WPpJ7P8Ew0AY@opensource.cirrus.com>
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 xsFNBGIN/A0BEAC53jTDKBnSpHIA2nbtRfQjtiZLXw/8MbKTZEh0yDaz1qk/WvJDlTn0ezPS
 wFuwsayueIa65/FBgxkm95lmK4wzRYXy/N4RQKcXS/ixUXjJiYDfJp4oVwSFyCYt52LT/BK6
 yu38b1eU75dH+vifKjpCCpa/2DhUiRMUXTLCBjD11HLEAn1tTIOSOWwomY4PZInXMx7jgRfr
 xDhmjx+UDCm46zbG1QkxPQCya3v7f3Gtje47O5SZoAGOLnmcj2kif8B3UqsT0ixi+hA7ks4C
 MegtE99hfDe9azSIfPk46lO9D+Uh1vePwaMd1CiQoIoIKQJebmSPDZxUYn0oMJVXFibmDzlh
 g2RhTsXdU6XK5O5hwAxCI9LPnagtEeDmVOifrHqhC/LbaghmA98gYnhwqLd81KvxrDB+/M8D
 ZZzuVSOyz/eqZt6qoM9XciER8c4JuXCpREJPVrmPkSiJRO/FN4/G/TqnNT70L7XwlHrBsLhJ
 LUTRPqHdqkvNITOX1kqiaSTrz7P9DeXm0mPUzFoJJT7XNW1iWl0LuWwFRSEGbaE3IBWUTJ2o
 UyvUJ4fr49Ma1DI3Aps8UZjzHb57AA2mMgdbnjxJ1RALKrYOB9oOHwm92BplfiInz0qb57o6
 fWrp/g3bfjC8f5oxVB0KF8ECprJ+ah5glKefpXgktX1/okToJQARAQABzSBSYWZhZWwgRGlu
 aXogPHJhZmFlbEByaXNldXAubmV0PsLBjwQTAQgAORYhBIcMta01JsogprHs0qLKMuxhvE5c
 BQJiDfwOBQkSzAMAAhsDBQsJCAcCBhUICQoLAgUWAgMBAAAKCRCiyjLsYbxOXFN6EACWtGc0
 uyG83e/3cM4MvYViPZjqWaLAroODTOaXAkZYpQNeILbVfn3f6VGu1ryDaLyDTwD4Vu7xwikQ
 PKSLQI9L/qFJKfBOIinuHkvspfrvss3aObdTNfv4lPXNEStNwbcKHdycsg8T47Nbk8UpMJ6i
 4PI5jjhuaiOqDdmOVnZmYTcyZk0Xn+8222D2Om1TCbn7d5qQzuZAslofIQgWA0U+I4xhrmQB
 oHnj9uM4a7KbjEDspHc3BmOequBgQRuLZqIU+GbHGYmQHIviZLgSxGLinwLMdgNaImbWldnk
 jWxfLHdQlhPrnj64+Fzb6KawXcV0p3HUXUfjcBGcr9jzU2nztLT1htzBpeOafXxsDy1EHc1n
 rK3czjshGUYh2osD/EAPiirCMHlSu3R+l9R8P6aiyY1r/S2W34nYlApsol/06bzcP/ZLlDHx
 rTVEn4tmzjcXXT8+An8/Sx0NZqyyJb1kGQPCauvVB6AS00CyW6m2zlcKZmMsn/BnHmpUPNzK
 l5lMUcBa64P6RDrGB1453/8NrIIVtrQenXX99xYPiRfF3FOxpgnJILBFqWfs8OE4x+vZka/z
 HfexVoh2YEN4VTxgnin1vB5qjnANxhIolUzjY660eMFugEtgjZLaYR46Fhsbv8Ny7EkZAQIZ
 miuRMuwomfBNUcd7vlJ4YHbsx0pB287BTQRiDfwOARAA3by1i6TQ8IIHUk63AsHOA7kjUe4F
 OnMGOofUuFjpKxAfyE1TvOY24Ci2UvIrWSIuOV8PZwvtOtQMwEIbSQGYwj0gjdZeWelFtMxj
 9zuGdVPK3AIprNP/HvkPN5YbomeNQ4sEPYnRAhblIV8giCg0Y7iio4E3WzBYbD5blfpjZqhO
 WPmQnyQHSODEnJQpUqACraIA8GRKfK18bVsGKUp9d0IDe5mUKbbsAVKA2yZFdkdjevPDNR5h
 /FkGshZK6cstQmuhlC/FtGZuo1EMFmB06jvIjJyK6+UnzOcat0dKOvZIHkUrfW5I9775Dgxd
 5F+TVkDD6fECUNU//wDCTfJw3vlGrkAJta+kE8+V9ZIb4sdgJt5cxOz3RejlgdHHkwJzSCQN
 S2MHsfhIEsB7C18wukK6ynY9b8MJp+Lkjzj0l6+cWEnRqiknt5q5Y/CMEa5IdehQ9jGbxtsQ
 koj1Gtx5wf6L9W62EVkX/lkH+zKuBHlkBJRvWr5hv7StCmhtINAjb5eg0KuwSzQ9saAh9Pq+
 66OL6IDYIG5i3t1GDzu9cYiSnruPuPPAywPsZRfMepPbCBKVIxlolpAgr5hHcxAbGRunvSV/
 v8edAea7wo5MbS1f+eXOsy4YGUUPVL3NEfk8sBiz9a60fdEYmdwF45+gbwaMgynghW7WAk4z
 x4R6YzEAEQEAAcLBfAQYAQgAJhYhBIcMta01JsogprHs0qLKMuxhvE5cBQJiDfwPBQkSzAMA
 AhsMAAoJEKLKMuxhvE5c8B4P/0EVWYJQ9DcCEc3/FC1W5TQb0ApVyAFU61jy71vIU4sar0Dk
 Eap7HKbd9b0d90sna2NC6FRRdkwlJhhv+kk9zbqSf0vyETiVBpAp9xkNYjRty6MjOHIDJzxN
 4TuxMehEFmTbPrZECGmCL4iO4G0lF2NBhoHeLN69p/ZDtug1jWVGRcjWZHD/6RoDvgbBuInc
 T6Ar3+oBEOR2Caja5L6TBep8huuxIRVlq+8ydXiO8XFObL/0GIiuS+vBWGoOjZBmefZfnbCC
 77sgCnDDGjOsDEsa1CxfFXRnFkPLKWzASjqKtGXHwQUou3X2Xjg14aqNceQS18IcxHrg+x4m
 N/35WCT1SfdYAkoeZ8xi3u8vQrswz8Mw09J4DB/fVusPGWiVGsXJab5UwGcpFZwEnOR2CxxY
 zUb9E+VIVaXKAwFIRydi9xutusS1rbtAIhjEqaXaShEPgAhK1/S7HR1rL1eRVhERdjjJMIMa
 MAfZggHtg85n/y6W/fkiJfS08oRmKge58TkYuWUKAuu3LX0mqWZ4hZUOhUKGDefZFtE+u3lT
 WkHO3liKH/s76xAL204CoIUxdMVIShgu88skNeEHN03Nx+4GpdyLZpZoE9aM0dTd+Xgtb56U
 0qJOPhLLp9V74xZ2hvOaof5+L128v/1mJls7r7SXsZoVD9Y9cbRlbon0vFSF
In-Reply-To: <aw20WPpJ7P8Ew0AY@opensource.cirrus.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------pEGxpno8M6M7dZu3gMM8wnvz"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------pEGxpno8M6M7dZu3gMM8wnvz
Content-Type: multipart/mixed; boundary="------------yfU9TXLmPl9Fv48z04g6uocp";
 protected-headers="v1"
From: Rafael Diniz <rafael@riseup.net>
To: ckeepax@opensource.cirrus.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Message-ID: <1878b017-ec80-49a0-bec1-140b7c406048@riseup.net>
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
 <179605768224.253439.5326941105161680687.b4-review@b4>
 <aw2u+KhmKu9nAALH@opensource.cirrus.com>
 <a0cfee28-a634-4f02-8c4b-ee66fdc04471@sirena.org.uk>
 <aw20WPpJ7P8Ew0AY@opensource.cirrus.com>
 <aw20WPpJ7P8Ew0AY@opensource.cirrus.com>
In-Reply-To: <aw20WPpJ7P8Ew0AY@opensource.cirrus.com>

--------------yfU9TXLmPl9Fv48z04g6uocp
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDU6Mzc6MjhQTSArMDAwMCwgQ2hhcmxlcyBLZWVw
YXggd3JvdGU6DQo+IEkgZ3Vlc3Mgd2UgY2FuIGRvIGEgc2V0dXAgdGhhdCBnbGl0Y2hlcyB0
aGUgYWN0aXZlIHN0cmVhbSB0dXJuaW5nDQo+IGFjdGl2ZSBvbiBhbmQgb2ZmIGFuZCBzZWUg
aWYgYW55b25lIGNvbXBsYWlucy4NCg0KSSBjYW4gc2F5IGhvdyB0aGF0IGdvZXMgb24gdGhp
cyBjYXJkLCBiZWNhdXNlIEkgdHJpZWQgaXQgYmVmb3JlIHRoZQ0Ka2VybmVsIHBhdGNoLCBh
cyBhIHVzZXItc3BhY2Ugd29ya2Fyb3VuZC4gU2ltdWx0YW5lb3VzIHBsYXliYWNrIGFuZA0K
Y2FwdHVyZSBpcyB0aGUgbm9ybWFsIGNhc2UgaGVyZTogdGhlIGNhcmQgaXMgdGhlIGF1ZGlv
IGZyb250IGVuZCBvZiBhbg0KSEYgdHJhbnNjZWl2ZXIgKHNCaXR4KSwgYW5kIHRoZSBkYWVt
b24gcnVucyBib3RoIHN0cmVhbXMgdGhlIHdob2xlIHRpbWUNCml0J3MgdXAuDQoNCldpdGgg
dGhlIGNvZGVjIGFzIGNsb2NrIHByb3ZpZGVyLCBjbGVhcmluZyBBQ1RJVkUgc3RvcHMgQkNM
SyBhbmQgTFJDTEssDQphbmQgdGhlIFBpJ3MgSTJTIChiY20yODM1LWkycyBhcyBjb25zdW1l
cikgY29tZXMgYmFjayBvbmUgd29yZCBvdXQgb2YNCnN0ZXAuIE9mIDUyIEFDVElWRSBvZmYv
b24gY3ljbGVzIHdpdGggYm90aCBzdHJlYW1zIHJ1bm5pbmcsIDM4IGxlZnQgdGhlDQpjYXB0
dXJlIHdpdGggaXRzIGxlZnQgYW5kIHJpZ2h0IGNoYW5uZWxzIHN3YXBwZWQuIFRoZSBzd2Fw
IHN0YXlzIHVudGlsDQp0aGUgc3RyZWFtIGlzIHJlc3RhcnRlZCwgc28gaXQgaXNuJ3QgYSBz
aG9ydCBnbGl0Y2ggZm9yIHRoZSBjYXB0dXJlDQpzaWRlLCBhbmQgaW4gb3VyIGNhc2UgaXQn
cyB0aGUgcmFkaW8ncyByZWNlaXZlIGNoYW5uZWwgdGhhdCBlbmRzIHVwIG9uDQp0aGUgd3Jv
bmcgc2lkZS4gVGhlIHdvcmthcm91bmQgaGFkIHRvIGNoZWNrIHRoZSBjaGFubmVsIG9yZGVy
IGFuZCBjeWNsZQ0KQUNUSVZFIGFnYWluIHVudGlsIGl0IGNhbWUgYmFjayByaWdodDogMi45
IGN5Y2xlcyBwZXIgc3RhcnQgb24gYXZlcmFnZSwNCjEyIGF0IG1vc3QuDQoNClNvIHRvZ2ds
aW5nIEFDVElWRSB3b3VsZCBzd2FwIG9uZSBmYXVsdCBmb3IgYW5vdGhlciBoZXJlLiBUd28g
d2F5cyBvdXQNCnRoYXQgSSBjYW4gc2VlOg0KDQogIDEpIEtlZXAgdjMvdjQncyBiZWhhdmlv
dXI6IGJvdGggY29udmVydGVycyBhcmUgdXAgb25seSB3aGlsZSBhIHN0cmVhbQ0KICAgICBy
dW5zLCBhbmQgYm90aCBhcmUgZG93biB3aGVuIHRoZSBjYXJkIGlzIGlkbGUuIFRoZSBjb3N0
IGlzIHRoZSB1bnVzZWQNCiAgICAgY29udmVydGVyIGR1cmluZyBzaW5nbGUtZGlyZWN0aW9u
IHVzZS4NCg0KICAyKSBQb3dlciB0aGUgY29udmVydGVycyBzZXBhcmF0ZWx5LCBhbmQgd2hl
biBvbmUgY29tZXMgdXAgdW5kZXIgYW4NCiAgICAgYWN0aXZlIGludGVyZmFjZSwgY3ljbGUg
QUNUSVZFLCBidXQgb25seSB3aGVuIHRoZSBjb2RlYyBpcyBjbG9jaw0KICAgICBjb25zdW1l
ci4gS2VlcCAxKSB3aGVuIGl0J3MgY2xvY2sgcHJvdmlkZXIsIHdoZXJlIHN0b3BwaW5nIEFD
VElWRQ0KICAgICBzdG9wcyB0aGUgYnVzIGNsb2Nrcy4NCg0KSSdkIHJhdGhlciBrZWVwIDEp
LCBidXQgSSBjYW4gZG8gMikgaWYgeW91IHByZWZlci4NCg0KVGhhbmtzLA0KUmFmYWVsDQo=


--------------yfU9TXLmPl9Fv48z04g6uocp--

--------------pEGxpno8M6M7dZu3gMM8wnvz
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEhwy1rTUmyiCmsezSosoy7GG8TlwFAmsN0IUFAwAAAAAACgkQosoy7GG8TlwP
iRAAjRgON3lxIKs9whYBgsrwRZopcube2v2Ieunb/aKM8pqToSlmEAk+DrXG9QERc7i/auWqkHKQ
IUZyCm2PhzgkFgaYi3tXGL5QHPvFHPj2bPDmPcYzGgAFxp9PguRGC4Ne0GHiNLR6pkyivHguUBKl
NGFnGBPjgtULXtl6SLUWuZL0NhBU8Ju38C5yAP56Xc7raLDWXKdbGsupp/rpnvhWfFQl6zdJkZ7A
iORj2F2mvF1+DMww5JmQYdBRTEb+aBWB8L8qo85zVe5ZGfZPnxEpsECMugvEaUAXXlAN/Rc2/MIY
yOYFcmilpiBowkgbjt/A/azbTtSU/xBd7dzT4XL9BczpcMLkMu2Tqoc6bbuK3HyOOnaPex1TdFZO
KipXqhMG+IMSoMxOEDfMrjk1XLDBRac+yXYy09T/zx8eXrcDjy8Bh/Y/sxXQzQslLsrwt1awrX3p
GhxpVUVpDe27fggNhWSHuJZQzBuGV9H6h/CaNEhaiGXDZb3QKhj4d4i28trVnsIp181NWxvcf/Kr
jCuPgo42N1tJXyY5WPGYeVbvVg5r+veh6rOgN8FdbnjFOh0SSrX2hqNsFSfoIYKTOECAJnS4aZUn
2SNUomOOSDd+te7j7TQgWKv1vdi/kMlncpe35oXTjY0N1Ttsd4q7KK6/JMcXH0tkOn00DnUs1gKh
By8=
=2imG
-----END PGP SIGNATURE-----

--------------pEGxpno8M6M7dZu3gMM8wnvz--
