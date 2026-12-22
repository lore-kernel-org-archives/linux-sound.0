Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923263;
	b=44JJyDsfBsaWU+nBho/obWaKTodQqHKPHKxRWZulKGcA8V4dNC/A9CKqHpc3iZCNmF5z
	 FDwsd8VSSzF5ywGcotfCJ1xigYsFwWNFEmoh1dP77ZMJHe+GM4bPnE54MXLFYJswdy3rg
	 I24irvpIzFF3WGCWIVfn/4Nk6Wkm1wIW3JOpLAtVZrf0N8e0wJa1nlhaB6NR3BNI46yUO
	 F/N81gFf9D2GH9KKuGuE9zIg1hBHnkOn4APROPr2BCqGxjtOfY8Elc2RH0TYK/scrpTD1
	 atNyYa6RbGkxO9vRpUl6+jDWjhCeEszJ6V6PZz7j4iTbPb/ZT9hhQiVsyKckOaSTAiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923263;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Rz+HOb0BsWwlEV0aLhd5NQgz7Pq5UXZmCq821RIOiEQ=;
	b=ThYq/dRnk7ePrvceLS94IN907oIWb9aBxDJUs5mIZQcmEqhAo3b4UTkVa87z8WvJPFrt
	 5YHFPSSBgrYKRCIf11OD9kmDIKdy4YU9lCfMwdey3rJuFMX1+ICKdN2MxLY/K7CYADbY9
	 vcJgOg1d+J2tevWnEmBqUSnWkF+9uQ+Xloc3594kj7iUZsAF/7USK7ue8bPArwSXbFRHw
	 4f9AAxzgNfJOi1G9UQ2Vfyes0iTPTJIjbS47S6Y/IcIW3LK5YZTf362dXh1FYELDhU2Ut
	 c7Z4Lo7n7QPqkvlS2v5SPhy+6zPAkPbgToBgRpYWogwEFxF1h+jqyaseItmLMVsRRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=YW8wy5lj;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A16606A336
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 07:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A16606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=YW8wy5lj
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BM77T5T01499116, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797923249; bh=Rz+HOb0BsWwlEV0aLhd5NQgz7Pq5UXZmCq821RIOiEQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=YW8wy5ljVtXSYsVtYCNMdDjDNUust7UkR0XO9SFI2gu5d7JN+6xKV47iZMpMnm19U
	 ViYSPzxReYpcoxiUtyzdriHdeZlm5qPxWCDR5ysNsGDleB5NHe33q0biGACe7fr2Mw
	 GYTn6tHpxd7wMjfRjgtWMzF50wejt1276gpxJst+Pkik98PAliUFcUohrVU558ehTq
	 C7vQ7Uxq8PKRpwljvoXcpIkGMq1JjB7zzYre541o1bUNiLsAfsDJMoK7uW9IkhsqYX
	 A3M8cLu79mUxhAK1QpYbcIMy1CJnPgx1zfnNB4dUkNqPC8mWlXqkxo5NW1014ehz4h
	 UdLP4vq9JBaZA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BM77T5T01499116
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 15:07:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:07:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 22 Dec 2026 15:07:30 +0800
From: Kailang <kailang@realtek.com>
To: Ibrahim Vatansever <ibrahimvatansever@gmail.com>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
CC: Takashi Iwai <tiwai@suse.com>
Subject: RE: ALSA: hda/realtek: no speaker output on HP Pavilion Power
 15-cb0xx (ALC295, 103c:836b)
Thread-Topic: ALSA: hda/realtek: no speaker output on HP Pavilion Power
 15-cb0xx (ALC295, 103c:836b)
Thread-Index: AQHdkEuAcDq/nrK8r0+IS9H0qhNk9rdopFjQ
Date: Tue, 22 Dec 2026 07:07:30 +0000
Message-ID: <c8d4292118074482a12022720c309c6b@realtek.com>
References: <CAOpBUqjpyRfofyg6o6=EG1xCx+EnWQY+JRsYXPEJ21NtLwCi9A@mail.gmail.com>
In-Reply-To: <CAOpBUqjpyRfofyg6o6=EG1xCx+EnWQY+JRsYXPEJ21NtLwCi9A@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

SGksDQoNClRoaXMgdW5pdCBkaWRuJ3QgdXNlIGFsYzI5NS1ocC14MzYwIG1vZGVsLiBCZWNhdXNl
IHRoaXMgdW5pdCBkb24ndCBoYXZlIGkyUyBzcGVha2VyLg0KVGhpcyB1bml0IG9ubHkgc3VwcG9y
dGVkIGludGVybmFsIGNsYXNzLUQgc3BlYWtlci4NCg0KLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0t
LS0NCkZyb206IElicmFoaW0gVmF0YW5zZXZlciA8aWJyYWhpbXZhdGFuc2V2ZXJAZ21haWwuY29t
PiANClNlbnQ6IFN1bmRheSwgRGVjZW1iZXIgMjAsIDIwMjYgMjoyOSBQTQ0KVG86IGxpbnV4LXNv
dW5kQHZnZXIua2VybmVsLm9yZw0KQ2M6IFRha2FzaGkgSXdhaSA8dGl3YWlAc3VzZS5jb20+OyBL
YWlsYW5nIDxrYWlsYW5nQHJlYWx0ZWsuY29tPg0KU3ViamVjdDogQUxTQTogaGRhL3JlYWx0ZWs6
IG5vIHNwZWFrZXIgb3V0cHV0IG9uIEhQIFBhdmlsaW9uIFBvd2VyIDE1LWNiMHh4IChBTEMyOTUs
IDEwM2M6ODM2YikNCg0KDQpFeHRlcm5hbCBtYWlsIDogVGhpcyBlbWFpbCBvcmlnaW5hdGVkIGZy
b20gb3V0c2lkZSB0aGUgb3JnYW5pemF0aW9uLiBEbyBub3QgcmVwbHksIGNsaWNrIGxpbmtzLCBv
ciBvcGVuIGF0dGFjaG1lbnRzIHVubGVzcyB5b3UgcmVjb2duaXplIHRoZSBzZW5kZXIgYW5kIGtu
b3cgdGhlIGNvbnRlbnQgaXMgc2FmZS4NCg0KDQoNCkhlbGxvLA0KDQpUaGUgaW50ZXJuYWwgc3Bl
YWtlcnMgb24gdGhlIEhQIFBhdmlsaW9uIFBvd2VyIExhcHRvcCAxNS1jYjB4eCBwcm9kdWNlIG5v
IHNvdW5kIHVuZGVyIExpbnV4LiBUaGUgc3RyZWFtIHBsYXlzIG5vcm1hbGx5IChQQ00gaXMgUlVO
TklORyBhbmQgdGhlIG1peGVyIHdvcmtzKSwgYnV0IG5vdGhpbmcgY29tZXMgb3V0IG9mIHRoZSBz
cGVha2Vycy4gVGhleSB3b3JrIHVuZGVyIFdpbmRvd3Mgd2l0aCB0aGUgSFAvUmVhbHRlayBkcml2
ZXIuDQoNCkhhcmR3YXJlOg0KICBTeXN0ZW06ICAgICBIUCBQYXZpbGlvbiBQb3dlciBMYXB0b3Ag
MTUtY2IweHggKFNLVSAyQ1I3NEVBI0FCOCwgYm9hcmQgODM2QikNCiAgQklPUzogICAgICAgSW5z
eWRlIEYuNDIgKDA4LzE2LzIwMjEpDQogIENvbnRyb2xsZXI6IEludGVsIENNMjM4IEhEIEF1ZGlv
IFs4MDg2OmExNzFdLCBzdWJzeXN0ZW0gWzEwM2M6ODM2Yl0NCiAgQ29kZWM6ICAgICAgUmVhbHRl
ayBBTEMyOTUsIHZlbmRvcl9pZCAweDEwZWMwMjk1LA0KICAgICAgICAgICAgICBzdWJzeXN0ZW1f
aWQgMHgxMDNjODM2YiwgcmV2aXNpb25faWQgMHgxMDAwMDINCiAgS2VybmVsOiAgICAgNy4wLjAt
NDQtZ2VuZXJpYyAoVWJ1bnR1IDI0LjA0IEhXRSkNCg0KVGhlIHF1aXJrIHRhYmxlIGhhcyBubyBl
bnRyeSBmb3IgMTAzYzo4MzZiLCBzbyBvbmx5IHRoZSBnZW5lcmljIEhQIHZlbmRvciBmYWxsYmFj
ayBpcyBhcHBsaWVkOg0KDQogIHNuZF9oZGFfY29kZWNfYWxjMjY5IGhkYXVkaW9DMUQwOiBBTEMy
OTU6IHBpY2tlZCBmaXh1cCAgZm9yIFBDSSBTU0lEIDEwM2M6MDAwMA0KDQpXb3JrYXJvdW5kIHRo
YXQgcmVzdG9yZXMgdGhlIHNwZWFrZXJzICh0ZXN0ZWQsIHBlcnNpc3RlbnQgYWNyb3NzIHJlYm9v
dHMgYW5kIFMzIHN1c3BlbmQvcmVzdW1lKSwgbG9hZGVkIHdpdGggIm9wdGlvbnMgc25kLWhkYS1p
bnRlbCBwYXRjaD0uLi4iOg0KDQogIFtjb2RlY10NCiAgMHgxMGVjMDI5NSAweDEwM2M4MzZiIDAN
CiAgW21vZGVsXQ0KICBhbGMyOTUtaHAteDM2MA0KICBbdmVyYl0NCiAgMHgyMCAweDUwMCAweDA3
DQogIDB4MjAgMHg0MDAgMHg3NzcwDQogIDB4MjAgMHg1MDAgMHgwZA0KICAweDIwIDB4NDAwIDB4
MzAwMA0KDQpUaGF0IGlzLCBBTEMyOTVfRklYVVBfSFBfWDM2MCBwbHVzIHRoZSBwcm9jZXNzaW5n
IGNvZWZmaWNpZW50cyBDT0VGIDB4MDcgPSAweDc3NzAgYW5kIENPRUYgMHgwZCA9IDB4MzAwMCBv
biBub2RlIDB4MjAuIEFwcGx5aW5nIHRoZSAiYWxjMjk1LWhwLXgzNjAiIG1vZGVsIGFsb25lIHdh
cyBub3QgZW5vdWdoOyB0aGUgc3BlYWtlcnMgb25seSBzdGFydGVkIHdvcmtpbmcgb25jZSB0aGUg
dHdvIENPRUYgd3JpdGVzIHdlcmUgYWRkZWQgKHRlc3RlZCBhdCBydW50aW1lIHdpdGggaGRhLXZl
cmIsIHRoZW4gY29uZmlybWVkIHZpYSB0aGUgcGF0Y2ggZmlsZSkuIFRoZSBDT0VGIHZhbHVlcyBs
b29rIGxpa2UgYW4gZXh0ZXJuYWwgc3BlYWtlciBhbXBsaWZpZXIgZW5hYmxlLg0KDQpXaXRoIHRo
ZSB3b3JrYXJvdW5kIHRoZSBjb2RlYyBpcyBjb25maWd1cmVkIGFzOg0KICBsaW5lX291dHM9MiAo
MHgxNy8weDE0KSB0eXBlOnNwZWFrZXIsIGhwX291dHM9MSAoMHgyMSksDQogIEludGVybmFsIE1p
Yz0weDEyDQoNCkNvdWxkIGEgcXVpcmsgZW50cnkgZm9yIFNORF9QQ0lfUVVJUksoMHgxMDNjLCAw
eDgzNmIsIC4uLikgYmUgYWRkZWQgdGhhdCBhcHBsaWVzIHRoaXM/IEkgYW0gaGFwcHkgdG8gdGVz
dCBhIHBhdGNoIGFuZCBjYW4gcHJvdmlkZSBhbHNhLWluZm8gb3V0cHV0Lg0KDQpUaGFua3MsDQpJ
YnJhaGltIFZhdGFuc2V2ZXINCg==
