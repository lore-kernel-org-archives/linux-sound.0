Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704835;
	b=bIIPKBFW0YURyVF6/FhVsbo4SoaBAAunsMe/388FuejBxkdh77JRjQWz88ir0bL/b4Ff
	 3GZh6NPegDMxFvKiCS7Ovky8y6dZAbu56RYSGze1HlqoCzY3DwzM4wha11Fe91HlKxn//
	 6xfuM5npgz+x2s+LsgGKfhVnf0FAJuJt2lj6dJmqSZuYDQFtkvW66Vo5OPbAFHUst0+ew
	 zXa3yaDfFtugfXPvMN+vUzOnvX0AIsvsjj3Jn9Hii+8O1wDY9HKYPWeLmQM3Rkmg6+OLk
	 3lXCfICDQI5PooOX5qZE1IBM8RvDA8yvnC8f5m/JLZCesipjpVdUO7JC3oDwpkgvv5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704835;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:x-originating-ip:Content-Type:MIME-Version;
	bh=S12iqe83Fi6MqxPNrcetz1aCweVLRD3nyJaMuqZKqEE=;
	b=1/Z7u+y3vR5UbxrlhdVIZG18Iott2Fs1XqacSzexo7ESjZDZpSIBDppN+Ma5VJwkaUxh
	 NTziy/A9p6q3zFeCJbKKdVcSCK4uCTjcNnNJYnZyvyqv7s9eQusRiDhAYmMvBnMhAHb0f
	 SaZt6NMy6TsRGXf4YJRkvNmN2XfmgN2sv91tXzUm817zyOA6WTONDyA00FI1BXCvzArAh
	 U4eK6qT5Z18X38cwTiuVRwz0dzo/I0wpcu9Vx/CYKentZDX8z6e1SgvDCy6hO32iJMsyN
	 cgFhAEoGE3lvWNNv0sV0cLxW3kd2r9TEsNyIF7a4xKu1pt9z6iTCAHtOxOnLdGYH2Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LkCODv1K;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEEB606A31F;
	Thu, 31 Dec 2026 08:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LkCODv1K
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV8DYIk8669051, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798704815; bh=S12iqe83Fi6MqxPNrcetz1aCweVLRD3nyJaMuqZKqEE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version;
	b=LkCODv1KfV3VuXLd1BgJPByoosXjWBoytmX9RZTKfnPcxLLkAcrEkKD2AbHQUpwQP
	 B1XYh/ICVGuGqMtxVxVZnrY4V5LIKM1yJodi5pNSE78+RuMGTKHejm0jVbXHl0Do4r
	 E+2VApAyfp0AnUTeAim+cU+M+dImQJjhPZ2QP/AP4HAZo4qTnl0vGwec1vAdk+L7Uh
	 hf67jc+d+qNk84qYFY4Pvoi8HMh4EbCMlD54AVTH1Px2GptjTNuRvWCiHPtao4K7CI
	 WdEyuYhUEbRCYM0wuGRhTBh2AR/zd0PxgzmnrGg97eM6+uFGdSnHbKxvO4YHg0GPXu
	 WuUJczRsyfi+g==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV8DYIk8669051
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 16:13:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 16:13:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 16:13:35 +0800
From: Kailang <kailang@realtek.com>
To: "Takashi Iwai (tiwai@suse.de)" <tiwai@suse.de>
CC: " (alsa-devel@alsa-project.org)" <alsa-devel@alsa-project.org>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: Speaker no sound on  HP Pavilion platform
Thread-Topic: Speaker no sound on  HP Pavilion platform
Thread-Index: Ad2Y8fG6y4ooATeXQ5SygPoMrFowWQADKp/Q
Date: Thu, 31 Dec 2026 08:13:34 +0000
Message-ID: <6cfca154daa74bc3aef466cde3eaaa18@realtek.com>
References: <1d649bdcca8a44d592668e49299e098b@realtek.com>
In-Reply-To: <1d649bdcca8a44d592668e49299e098b@realtek.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_"
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Attached new patch.

-----Original Message-----
From: Kailang=20
Sent: Thursday, December 31, 2026 2:44 PM
To: Takashi Iwai (tiwai@suse.de) <tiwai@suse.de>
Cc: (alsa-devel@alsa-project.org) <alsa-devel@alsa-project.org>; linux-soun=
d@vger.kernel.org; 'linux-kernel@vger.kernel.org' <linux-kernel@vger.kernel=
.org>
Subject: Speaker no sound on HP Pavilion platform

Hi Takashi,

HP Pavilion x360 14m-dh1xxx (103c:866e) codec:ALC295 HP Pavilion Power 15-c=
b0xx (103c:836b) codec:ALC295

Both platforms have the same issue: there is no sound from the speaker afte=
r booting up.
Take this patch will solve the issue.

BR,
Kailang


--_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_
Content-Type: application/octet-stream; name="0000-alc295-hp-spk-v2.patch"
Content-Description: 0000-alc295-hp-spk-v2.patch
Content-Disposition: attachment; filename="0000-alc295-hp-spk-v2.patch";
	size=1245; creation-date="Thu, 31 Dec 2026 08:12:15 GMT";
	modification-date="Thu, 31 Dec 2026 08:01:52 GMT"
Content-Transfer-Encoding: base64

RnJvbSA1ZjBkMTA5N2ExNmRkMDQ0ZWQwODQxNWQxMjI0MzlmYjIzNDcxMjIwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBLYWlsYW5nIFlhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+CkRh
dGU6IFRodSwgMzEgRGVjIDIwMjYgMTU6NTY6MTIgKzA4MDAKU3ViamVjdDogW1BBVENIXSBBTFNB
OiBoZGEvcmVhbHRlayAtIFNwZWFrZXIgbm8gc291bmQgZm9yIEhQIFBhdmlsaW9uIHBsYXRmb3Jt
CgpIUCBQYXZpbGlvbiB4MzYwIDE0bS1kaDF4eHggKDEwM2M6ODY2ZSkgY29kZWM6QUxDMjk1CkhQ
IFBhdmlsaW9uIFBvd2VyIDE1LWNiMHh4ICgxMDNjOjgzNmIpIGNvZGVjOkFMQzI5NQpCb3RoIHBs
YXRmb3JtcyBoYXZlIHRoZSBzYW1lIGlzc3VlOiB0aGVyZSBpcyBubyBzb3VuZCBmcm9tIHRoZSBz
cGVha2VyIGFmdGVyIGJvb3RpbmcgdXAuClRha2UgdGhpcyBwYXRjaCB3aWxsIHNvbHZlIHRoZSBp
c3N1ZS4KVGhpcyBhcHBsaWVzIHRvIEFMQzIyNSwgQUxDMjk1LCBhbmQgQUxDMjk5IGNvZGVjcy4K
ClRlc3RlZC1ieTogRGF2aWQgRGlheiBGZXJuYW5kZXogPGRhdmlkaWF6ZnpAZ21haWwuY29tPgoJ
CUlicmFoaW0gVmF0YW5zZXZlciA8aWJyYWhpbXZhdGFuc2V2ZXJAZ21haWwuY29tPgpTaWduZWQt
b2ZmLWJ5OiBLYWlsYW5nIFlhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+CgpkaWZmIC0tZ2l0IGEv
c291bmQvaGRhL2NvZGVjcy9yZWFsdGVrL2FsYzI2OS5jIGIvc291bmQvaGRhL2NvZGVjcy9yZWFs
dGVrL2FsYzI2OS5jCmluZGV4IDRjMGRhOThjZmU0Mi4uZDU2Y2E5YjMwMTMyIDEwMDY0NAotLS0g
YS9zb3VuZC9oZGEvY29kZWNzL3JlYWx0ZWsvYWxjMjY5LmMKKysrIGIvc291bmQvaGRhL2NvZGVj
cy9yZWFsdGVrL2FsYzI2OS5jCkBAIC02NTgsNiArNjU4LDggQEAgc3RhdGljIHZvaWQgYWxjMjI1
X2luaXQoc3RydWN0IGhkYV9jb2RlYyAqY29kZWMpCiAJCWFsY191cGRhdGVfY29lZl9pZHgoY29k
ZWMsIDB4NGEsIDMgPDwgMTAsIDApOwogCQlhbGNfdXBkYXRlX2NvZWZleF9pZHgoY29kZWMsIDB4
NTcsIDB4MDQsIDB4MDAwNywgMHg0KTsgLyogSGlnaHQgcG93ZXIgKi8KIAl9CisJaWYgKHNwZWMt
PmNvZGVjX3ZhcmlhbnQgPT0gQUxDMjY5X1RZUEVfQUxDMjI1KQorCQlhbGNfdXBkYXRlX2NvZWZf
aWR4KGNvZGVjLCAweDBkLCAzPDwyLCAwKTsgLyogc3BlYWtlciB1bm11dGUgKi8KIH0KIAogc3Rh
dGljIHZvaWQgYWxjMjI1X3NodXR1cChzdHJ1Y3QgaGRhX2NvZGVjICpjb2RlYykK

--_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_--
