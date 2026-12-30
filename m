Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614301;
	b=hLHiYjx1PvkGN24wLRb/9QRFJ3JLBKA4lsAhLnDywHbMCyb1vKIilyBJMSkVyi6CMZs+
	 xuXEtw0G6GuLkVRLz2hgC6o6fUUMeeUJYQuP7CAMDBuLXRRa4Lw9o0hwaFsLxijJPy5Ug
	 EsW35J5nmDsJ5qX1fxzZ2ELZBwWg3U7WY+3aSxU5iDo2y4r9quhDiQaAtuaRdWBWf5odO
	 sN6maoFR6k5KgR9yoEFzA5SaiWvk//N5qLAHBTVeDU867nqehxOYm5WQzKJ5vuWfPtocT
	 jUKuu2hWelmWoPF+/0mccPP6FiCiU600XB+/OYUG+ik9jG0f1bxDw34hJ7jlmKvPiCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614301;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:x-originating-ip:Content-Type:MIME-Version;
	bh=U3OMl5jsdfq5e4NIM110PV4CSC4psWCVg9G+TU5UFJ4=;
	b=EBCdKu9tbcLsqv+vVS3WtkhtNOQ6zQr7Y/EEC/Vhh8DpSq1su5gMPKlB3vBdzm0QBajX
	 GCgME7DU47efZ2Q50Jsy4th7TJSU9xRk6BX3wXkUY0fm03ETWx7tIPxMgcPX2YsXaFYBJ
	 ZuCCd46ZQ5gIETMjFwcy1wGSrBv/MlhdVlDj5YnLJCPaxCpurxP/HIz6xLqFp/g92BX91
	 KQ8lWbmcB0EBWC8nAlPxPFy7DXYCZgoZVQEzQ81Q35j2j28wXwv7qUE7CuyMteEAbfUKx
	 zcLAZjpcRYsBRRt1dfOIlIBJsh7SD14c0xEY/o21FvR5gRvZAlWVpQLnIHPLIl6bU3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZVBjgEU+;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F70606A31F;
	Wed, 30 Dec 2026 07:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZVBjgEU+
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU74ZJ403941323, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798614275; bh=U3OMl5jsdfq5e4NIM110PV4CSC4psWCVg9G+TU5UFJ4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version;
	b=ZVBjgEU+kVZ6U64G2Q/FTjdARD7kGvcdPKTLE88veFSaPc2wckNUo0teK9RNRrOCy
	 DpDzL2o3TfiTJnPnhGHYysweXq1ksayjC0WCyP7AuKXObkOKYUeg/yKBnqCYi3d4Iu
	 +2IhB3Tgjv2PglwhZodg0nzzLtwqGf2vrMID+Z9ZOqnPjoWIeZERfbeeYmdc9wxVcw
	 Q/0aO/44JOSVSmHnHwIBHXgUjG7+g6ARdCfQwU1nce/WVOivF4MmFQqlbcQeaBmo5P
	 pT4/RvTS74o9+gEMpJBeukzZoXwLik7e33d1VYZlNPCuv9oTorlUuHi72y91YRutme
	 +gy0qux6RHZag==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU74ZJ403941323
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 15:04:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 15:04:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 15:04:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 15:04:35 +0800
From: Kailang <kailang@realtek.com>
To: David Diaz Fernandez <davidiazfz@gmail.com>
CC: "tiwai@suse.com" <tiwai@suse.com>, "perex@perex.cz" <perex@perex.cz>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion x360
 14m-dh1xxx (ALC295, codec SSID 103c:866e)
Thread-Topic: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion x360
 14m-dh1xxx (ALC295, codec SSID 103c:866e)
Thread-Index: AQHdl04zWVigKUrUh0uWSNjJjoMRLbdzlbgA///rFoCAAah2QA==
Date: Wed, 30 Dec 2026 07:04:35 +0000
Message-ID: <55f38b7e25fa44d593ffae542d8c9c80@realtek.com>
References: <a75e47b8011a431099707a5f09f37a5a@realtek.com>
 <81C3D3F6-6EC5-4D2C-A606-01571E4A7C64@getmailspring.com>
In-Reply-To: <81C3D3F6-6EC5-4D2C-A606-01571E4A7C64@getmailspring.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_55f38b7e25fa44d593ffae542d8c9c80realtekcom_"
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--_002_55f38b7e25fa44d593ffae542d8c9c80realtekcom_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

SGVyZSB1IHIuDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBEYXZpZCBEaWF6
IEZlcm5hbmRleiA8ZGF2aWRpYXpmekBnbWFpbC5jb20+IA0KU2VudDogVHVlc2RheSwgRGVjZW1i
ZXIgMjksIDIwMjYgOTo0NSBQTQ0KVG86IEthaWxhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+DQpD
YzogdGl3YWlAc3VzZS5jb207IHBlcmV4QHBlcmV4LmN6OyBsaW51eC1zb3VuZEB2Z2VyLmtlcm5l
bC5vcmc7IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNClN1YmplY3Q6IFJlOiBbQlVHXSBB
TFNBOiBoZGEvcmVhbHRlazogTm8gc3BlYWtlciBvdXRwdXQgb24gSFAgUGF2aWxpb24geDM2MCAx
NG0tZGgxeHh4IChBTEMyOTUsIGNvZGVjIFNTSUQgMTAzYzo4NjZlKQ0KDQoNCkV4dGVybmFsIG1h
aWwgOiBUaGlzIGVtYWlsIG9yaWdpbmF0ZWQgZnJvbSBvdXRzaWRlIHRoZSBvcmdhbml6YXRpb24u
IERvIG5vdCByZXBseSwgY2xpY2sgbGlua3MsIG9yIG9wZW4gYXR0YWNobWVudHMgdW5sZXNzIHlv
dSByZWNvZ25pemUgdGhlIHNlbmRlciBhbmQga25vdyB0aGUgY29udGVudCBpcyBzYWZlLg0KDQoN
Cg0KSGkgS2FpbGFuZywNCg0KVGhhbmsgeW91LiAweDBkID0gMHhhMDIzIHdvcmtzIG9uIHRoaXMg
bWFjaGluZS4NCg0KSSB0ZXN0ZWQgaXQgd2l0aCBDT0VGIDB4MDcgbGVmdCBhdCBpdHMgb3JpZ2lu
YWwgdmFsdWUgKDB4MDIwMCk6DQoNCiAgQ09FRiAweDBkICAgU3BlYWtlcnMNCiAgMHhhMDJmICAg
ICAgc2lsZW50ICAgICAob3JpZ2luYWwgdmFsdWUpDQogIDB4YTAyMyAgICAgIHdvcmsNCg0KVGhl
IHNwZWFrZXJzIGFsc28gd29yayBhZnRlciByZWxvYWRpbmcgc25kX2hkYV9pbnRlbCB3aXRoIHlv
dXIgdmVyYiBpbiB0aGUgcGF0Y2ggZmlsZS4gVGhlIGhlYWRwaG9uZXMgd29yayBhbmQgYXJlIGNs
ZWFuLCB3aXRoIG5vIHdoaW5lLg0KDQpJIGNhbiB0ZXN0IGEga2VybmVsIHBhdGNoIGZvciBjb2Rl
YyBTU0lEIDEwM2M6ODY2ZS4NCg0KVGhhbmtzLA0KRGF2aWQNCg0KT24gRGVjIDI5IDIwMjYsIGF0
IDQ6MDIgYW0sIEthaWxhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+IHdyb3RlOg0KDQo+IEhpIERh
dmlkLA0KPg0KPiBDb3VsZCB5b3UgdGVzdCBhZ2FpbiB3aXRoIGJlbG93IHZlcmI/DQo+DQo+IFt2
ZXJiXQ0KPiAgMHgyMCAweDUwMCAweDBkDQo+ICAweDIwIDB4NDAwIDB4YTAyMw0KPg0KPiAweDBk
IDogMHgzMDAwICB0aGlzIHZhbHVlIHdhcyB3cm9uZy4NCj4NCj4gQlIsDQo+IEthaWxhbmcNCg==

--_002_55f38b7e25fa44d593ffae542d8c9c80realtekcom_
Content-Type: application/octet-stream; name="0000-alc295-hp-spk.patch"
Content-Description: 0000-alc295-hp-spk.patch
Content-Disposition: attachment; filename="0000-alc295-hp-spk.patch";
	size=524; creation-date="Wed, 30 Dec 2026 07:04:03 GMT";
	modification-date="Wed, 30 Dec 2026 06:52:54 GMT"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYyBiL3NvdW5kL2hk
YS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYwppbmRleCA0YzBkYTk4Y2ZlNDIuLmM3YTkzNzk5ZGM1
OCAxMDA2NDQKLS0tIGEvc291bmQvaGRhL2NvZGVjcy9yZWFsdGVrL2FsYzI2OS5jCisrKyBiL3Nv
dW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYwpAQCAtNjU4LDYgKzY1OCw3IEBAIHN0YXRp
YyB2b2lkIGFsYzIyNV9pbml0KHN0cnVjdCBoZGFfY29kZWMgKmNvZGVjKQogCQlhbGNfdXBkYXRl
X2NvZWZfaWR4KGNvZGVjLCAweDRhLCAzIDw8IDEwLCAwKTsKIAkJYWxjX3VwZGF0ZV9jb2VmZXhf
aWR4KGNvZGVjLCAweDU3LCAweDA0LCAweDAwMDcsIDB4NCk7IC8qIEhpZ2h0IHBvd2VyICovCiAJ
fQorCWFsY191cGRhdGVfY29lZl9pZHgoY29kZWMsIDB4MGQsIDM8PDIsIDApOyAvKiBzcGVha2Vy
IHVubXV0ZSAqLwogfQogCiBzdGF0aWMgdm9pZCBhbGMyMjVfc2h1dHVwKHN0cnVjdCBoZGFfY29k
ZWMgKmNvZGVjKQo=

--_002_55f38b7e25fa44d593ffae542d8c9c80realtekcom_--
