Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417519;
	b=LM+2EJb4aSq8PNZoMFhtjENotjQavKctLeAPhaoQzAENIqbfwpV9Pe58TjLO+WIDTQ62
	 SzfpLX3HmdOfeIVUMqFwg4oxJ4aLiE/Z4kGnEg6dF98gd5RhiCUlJRN5nzYRAOd8+qP5d
	 FHK10TAkYFACOuKtx2GP0lEciRGnqJ1upXNkLphbX3EFF8yVbYIcCfiyVhzqvOmT4EE7x
	 ICVIhs79AAVrodSD0VlRD1GrYy3i1xnUwnx+wUzYMMKRcCr9hHA1YxSutCiwL0R7yrcJN
	 QCp4m3iXJ/9mUFEqZ7hF3nF1VmbKwXDnASrAZcvX7zQJ5fEg8DHhJhuiNXs7w7jefUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417519;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:
	 Message-ID:Date:MIME-Version:To:Cc:References:Subject:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=2i4fm1CiocWyvlsyzS51ur7USF+65s4LloXa4A7+uL4=;
	b=AzAGu1ojBB8Jg6fZa9U2L0dXuA983qykmjP+V72VPpxrP6dL8PU4HKtah6FGLItekXwo
	 W1nChlO7KFtvW5B+wWggzGsxussh176ND1/yw0FaAhLcqD8IlgH52qySufKpxYuAsUU5/
	 8d4aeS2w4+cemUchM0ad39/F5zg4l5D4ZCBCCPlFghp+ft+x5fSQ+8Z34dFAWYeuxnhAL
	 Aoe5HRHCI8Hs7IqY1MvVFen301aTtwoJpVBKL6PtyGHQSf/pM6zXlvQSqp40GWAXh8WyM
	 tHo4XK5+95SxzijCBxMMwdR2Uvbz74L6l+dqasoAyxXD4ui/KcPuuATnf/4+oizKgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=p3Ql7Ot1;
	arc=none smtp.remote-ip=198.252.153.129
Received: from mx1.riseup.net (mx1.riseup.net [198.252.153.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F33D606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 20:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F33D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=p3Ql7Ot1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1796417512; bh=2i4fm1CiocWyvlsyzS51ur7USF+65s4LloXa4A7+uL4=;
	h=Date:To:Cc:References:Subject:From:In-Reply-To:From;
	b=p3Ql7Ot1sS5MNhmmNFAR1s8JQ4g+Gvg/YpvG5N8AGWIgrGpWw4Vmmy/pP8BIjoTXq
	 Wo611COFzEVU5Be8wczNgMg/s37oIlgEAW3jSUWMVxywFVZIcwdhkBvSm8Mw1qFR2R
	 M6+F0PYp/C7oXO3SBbEm80KCYVlRS6Zmp+HjwGA8=
Received: from fews04-sea.riseup.net (fews04-sea-pn.riseup.net [10.0.1.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1.riseup.net (Postfix) with ESMTPS id 4jh3Zc40PCzDqMT;
	Fri,  4 Dec 2026 20:51:52 +0000 (UTC)
X-Riseup-User-ID: 83AFC0EAA0AB298940E02C4EC286D6ADFEB302BC29519A125B15739797B9D31D
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews04-sea.riseup.net (Postfix) with ESMTPSA id 4jh3ZZ47dZz5vW3;
	Fri,  4 Dec 2026 20:51:50 +0000 (UTC)
Message-ID: <0d401d6f-291a-4e6c-bf8c-3f18430fe2db@riseup.net>
Date: Fri, 4 Dec 2026 20:51:47 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: broonie@kernel.org
Cc: ckeepax@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, patches@opensource.cirrus.com, linux-sound@vger.kernel.org
References: <20261130201710.3737693-1-rafael@riseup.net>
 <20261130201710.3737693-3-rafael@riseup.net>
 <a39cecc1-278c-4938-908e-8e66be98a926@sirena.org.uk>
 <a39cecc1-278c-4938-908e-8e66be98a926@sirena.org.uk>
Subject: Re: [PATCH v4 2/2] ASoC: wm8731: use one sample width for both
 directions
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
In-Reply-To: <a39cecc1-278c-4938-908e-8e66be98a926@sirena.org.uk>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Ib0wjFpjsJORlzXzTBgl0kgz"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Ib0wjFpjsJORlzXzTBgl0kgz
Content-Type: multipart/mixed; boundary="------------Lmw60ywzxM0hK3uDcd1Zk08E";
 protected-headers="v1"; hp="clear"
Message-ID: <0d401d6f-291a-4e6c-bf8c-3f18430fe2db@riseup.net>
Date: Fri, 4 Dec 2026 20:51:47 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: broonie@kernel.org
Cc: ckeepax@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, patches@opensource.cirrus.com, linux-sound@vger.kernel.org
References: <20261130201710.3737693-1-rafael@riseup.net>
 <20261130201710.3737693-3-rafael@riseup.net>
 <a39cecc1-278c-4938-908e-8e66be98a926@sirena.org.uk>
 <a39cecc1-278c-4938-908e-8e66be98a926@sirena.org.uk>
Subject: Re: [PATCH v4 2/2] ASoC: wm8731: use one sample width for both
 directions
Content-Language: en-US
From: Rafael Diniz <rafael@riseup.net>
Autocrypt: addr=rafael@riseup.net; keydata=
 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
In-Reply-To: <a39cecc1-278c-4938-908e-8e66be98a926@sirena.org.uk>

--------------Lmw60ywzxM0hK3uDcd1Zk08E
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMTI6MDA6MjJQTSArMDAwMCwgTWFyayBCcm93biB3
cm90ZToNCj4gUGxlYXNlIGRvIG5vdCBzdWJtaXQgbmV3IHZlcnNpb25zIG9mIGFscmVhZHkg
YXBwbGllZCBwYXRjaGVzLCBwbGVhc2UNCj4gc3VibWl0IGluY3JlbWVudGFsIHVwZGF0ZXMg
dG8gdGhlIGV4aXN0aW5nIGNvZGUuDQoNClNvcnJ5LCBJIG1pc3NlZCB0aGF0IHYzIDIvMiBo
YWQgYmVlbiBhcHBsaWVkIHdoZW4gSSBzZW50IHY0LiAgVGhlIG5leHQNCnZlcnNpb24gY2Fy
cmllcyBvbmx5IHRoZSBpbnRlcmZhY2UgYWN0aXZhdGlvbiBwYXRjaCwgYWdhaW5zdCBmb3It
Ny41Lg0KDQpUaGFua3MsDQpSYWZhZWwNCg==

--------------Lmw60ywzxM0hK3uDcd1Zk08E--

--------------Ib0wjFpjsJORlzXzTBgl0kgz
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEhwy1rTUmyiCmsezSosoy7GG8TlwFAmsTJ+QFAwAAAAAACgkQosoy7GG8Tlyh
8w//c8tLha5sEQPqkf976iKn+o8UK8KHFitZUB0Ly9jdnJgHa8Ux7YEhmU8G7MDcKweYGSQl7TVP
hmAxZKDn8HIMbr5cEV6S7FLO8Dd9pHXaRweazYGnBdQdfLIks3NChrz7gDH8MVd+nhjbiRr6g8YZ
ck7/+OQknQ0qEQFOZgU8KMvFkvGF0zyZWZ1IQtcR7TXMAUereVBhvlypQILwo7a/fomsjkf6+Sc1
47jnew5Hc/CliBihqep9Ippm+V16DnWRA3EbMq1lJNyoBSiQWGGtzkxVgi4gdggMme3mtlupRd+F
wyMPBTyBY2q0JYrlo9wdSwXTG1v8FQvUixKq3OoIx4E4e0D8lFntCdbuoNxNloH6fcDYPiOEveFE
P+HAJwxTr1L1BKeu2XHYSvvKkl8HBKNHIbltQX3JmkjoFanLXLgS4Oac30aW+QUJdpIgR8urGgVk
guqx7RMglqvLjwzkDarGeISoH83csilPSmpNa4GuuK6QOGNtsOxNIUyxYOz5/j9/0hlyJM7jb5mj
BLTpJWniDgpkgsAKCYgsqp2X+JR+sPoMWG9Ys5w49QwpnXVYYzLMBN2ELOipqUnnTHdT544xsiCF
QjnMMjrH7bnPrhsvCBABadOrFO6b7f00XfX+JxS18sZHY29DTFOcvt6N/bKOJs5gwz2urS3JffEh
oAQ=
=OfEi
-----END PGP SIGNATURE-----

--------------Ib0wjFpjsJORlzXzTBgl0kgz--
