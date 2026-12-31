Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704716;
	b=26aPt5TPTf1jSH4XkKNIGT8wHhnL3ETKpowK/hJwk3lJNyMDhRKMlUIXq6Y/Tr0zkcG1
	 LwNXE2WYQqEkM7xPR9GTiTh3R6Q3zlYaCziT/81pg8PaQ+N9AnlIDgTePZe/sr8oegS9Q
	 9rprW/gFTy+qCTVPHtTYEj9KthY9zeKtLYs/MnYIpAG4wW2Ot7EZfM0nuHIKdkOdUB/M+
	 9n2Us0br7OrgJZZ4CgH9JfY78/zFuyqWM8/AvjbVY0H5Y58VVyOskh+UG8VEH13rh/COl
	 rwCFzWVNKGjfh1d88W07ZZklium4R7mNNB8ette3z4GkFwtT2J3HUl7duAwgFY0r4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704716;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=k1IH0h2sd8q+nho8hxsIQTwGiihPeuVGizQGC92QzwI=;
	b=mTRDovwxeQOyZ3Ij68GDFRd3g1yTRHAT998CgXoO0z88eYVTSlb1/Rg/bb4UPVL+nt/d
	 GWE4iXLkhnZXkVTEbFxgSqvWDOnOyZuqjVrkiMqNZKyYEffqSZMvB8y4FAlBqIbhGC0HH
	 DIgmH4ju89bhGdpvst9eMFW/mDQDAAoHf9EnFEiHANI84ba7aCtxo0EkiLzhcrDwR6sk7
	 pVkvT8qcEplps+dzdMUmB7R2XVr0AEBieAl0SJ9vAIJbJ+cUJzR/cTIF2B5hNwSGwYSCu
	 uHBDAm0JOk55PUt4BMonecu+/gazWgibyS5v9V549Ojn5ujl9Q6zvp0Q5rpj7VJRF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Swecxr14;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2303606A31F;
	Thu, 31 Dec 2026 08:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2303606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Swecxr14
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV8BreJ6668455, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798704713; bh=k1IH0h2sd8q+nho8hxsIQTwGiihPeuVGizQGC92QzwI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Swecxr14MZr4l0soGdyuPAZfFuRAjHacCPBmB3z8O49/uT62Kro9jLWIWM1Yu6KxJ
	 YELQ8lTDjJxWhXJV9RW/XPAO1lCmA5VtYnDWoHOwThuNvWsngg4VaFKnCX1Ct7WEDc
	 Zv8H3twk9+meQ03tGxIsRBYXIU77Y9+4QtHJMdufNSoC4Fa7E0Qg4VvLOqbRbwvWMY
	 q+o2FJ28eZsmxol4U6u4CrM1nwgqpS54Opq/flAmL5pJzXn2pPNeAcA6gOwyDiho+x
	 BAAfSig1+hyxiqgG/HvQklH5ioLmb8AaKewWpf87vRTOEUdwqlBi0hQaIuiNMKWb1t
	 7Kb4BgdQZ+WkQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV8BreJ6668455
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 16:11:53 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 16:11:53 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 16:11:52 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 16:11:52 +0800
From: Kailang <kailang@realtek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: RE: Speaker no sound on  HP Pavilion platform
Thread-Topic: Speaker no sound on  HP Pavilion platform
Thread-Index: Ad2Y8fG6y4ooATeXQ5SygPoMrFowWf//fVoA//9mNrA=
Date: Thu, 31 Dec 2026 08:11:52 +0000
Message-ID: <dfdfa1a09dfc44cf9753e60dfd74760c@realtek.com>
References: <1d649bdcca8a44d592668e49299e098b@realtek.com>
 <sashiko-outbox-293650@kernel.org>
In-Reply-To: <sashiko-outbox-293650@kernel.org>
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

PiBTaG91bGQgY2xlYXJpbmcgQ09FRiAweDBkIGJpdHMgMzoyIGJlIHNjb3BlZCB0byB0aGUgYWZm
ZWN0ZWQgSFAgUGF2aWxpb24gbWFjaGluZXMgcmF0aGVyIHRoYW4gYXBwbGllZCB1bmNvbmRpdGlv
bmFsbHkgaW4gYWxjMjI1X2luaXQoKT8NCkhQIG1hY2hpbmUgaGFzIG1hbnkgU1NJRHMuIENPRUYg
MHgwZCBiaXRzIDM6MiBmb3IgMCB3YXMgdGhlIGRlZmF1bHQgdmFsdWUuDQpJIGhhdmUgYSBjaGFu
Z2UgZm9yIHRoaXMuIA0KKwlpZiAoc3BlYy0+Y29kZWNfdmFyaWFudCA9PSBBTEMyNjlfVFlQRV9B
TEMyMjUpDQorCQlhbGNfdXBkYXRlX2NvZWZfaWR4KGNvZGVjLCAweDBkLCAzPDwyLCAwKTsgLyog
c3BlYWtlciB1bm11dGUgKi8NCg0KVGhhbmtzLg0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0t
LQ0KRnJvbTogc2FzaGlrby1ib3RAa2VybmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4g
DQpTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIgMzEsIDIwMjYgMjo1NCBQTQ0KVG86IEthaWxhbmcg
PGthaWxhbmdAcmVhbHRlay5jb20+DQpDYzogbGludXgtc291bmRAdmdlci5rZXJuZWwub3JnDQpT
dWJqZWN0OiBSZTogU3BlYWtlciBubyBzb3VuZCBvbiBIUCBQYXZpbGlvbiBwbGF0Zm9ybQ0KDQoN
CkV4dGVybmFsIG1haWwgOiBUaGlzIGVtYWlsIG9yaWdpbmF0ZWQgZnJvbSBvdXRzaWRlIHRoZSBv
cmdhbml6YXRpb24uIERvIG5vdCByZXBseSwgY2xpY2sgbGlua3MsIG9yIG9wZW4gYXR0YWNobWVu
dHMgdW5sZXNzIHlvdSByZWNvZ25pemUgdGhlIHNlbmRlciBhbmQga25vdyB0aGUgY29udGVudCBp
cyBzYWZlLg0KDQoNCg0KVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBB
SSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwgaXNzdWUgdG8gY29uc2lkZXI6DQotIFtNZWRpdW1d
IEFMU0E6IGhkYS9yZWFsdGVrOiBhbGMyMjVfaW5pdCgpIHVuY29uZGl0aW9uYWxseSBjbGVhcnMg
Q09FRg0KICAweDBkIGdsb2JhbGx5DQotLQ0KDQpjb21taXQgNDI4OTcwYTMzMGI1NzhjYWYxY2Fi
MDE2OWNkODMyMDJjZTAxYzI0Ng0KQXV0aG9yOiBLYWlsYW5nIDxrYWlsYW5nQHJlYWx0ZWsuY29t
Pg0KDQpTcGVha2VyIG5vIHNvdW5kIG9uIEhQIFBhdmlsaW9uIHBsYXRmb3JtDQoNClRoaXMgcGF0
Y2ggYWRkcyBhIHdyaXRlIGNsZWFyaW5nIGJpdHMgMzoyIG9mIHZlbmRvciBDT0VGIDB4MGQgYXQg
dGhlIGVuZCBvZiBhbGMyMjVfaW5pdCgpIHRvIHVubXV0ZSBzcGVha2VycyBvbiB0d28gSFAgUGF2
aWxpb24gQUxDMjk1IHBsYXRmb3Jtcy4NCg0KPiBkaWZmIC0tZ2l0IGEvc291bmQvaGRhL2NvZGVj
cy9yZWFsdGVrL2FsYzI2OS5jIA0KPiBiL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjku
Yw0KPiBpbmRleCA0YzBkYTk4Y2ZlNDI2Li5jN2E5Mzc5OWRjNTgyIDEwMDY0NA0KPiAtLS0gYS9z
b3VuZC9oZGEvY29kZWNzL3JlYWx0ZWsvYWxjMjY5LmMNCj4gKysrIGIvc291bmQvaGRhL2NvZGVj
cy9yZWFsdGVrL2FsYzI2OS5jDQo+IEBAIC02NTgsNiArNjU4LDcgQEAgc3RhdGljIHZvaWQgYWxj
MjI1X2luaXQoc3RydWN0IGhkYV9jb2RlYyAqY29kZWMpDQo+ICAgICAgICAgICAgICAgYWxjX3Vw
ZGF0ZV9jb2VmX2lkeChjb2RlYywgMHg0YSwgMyA8PCAxMCwgMCk7DQo+ICAgICAgICAgICAgICAg
YWxjX3VwZGF0ZV9jb2VmZXhfaWR4KGNvZGVjLCAweDU3LCAweDA0LCAweDAwMDcsIDB4NCk7IC8q
IEhpZ2h0IHBvd2VyICovDQo+ICAgICAgIH0NCj4gKyAgICAgYWxjX3VwZGF0ZV9jb2VmX2lkeChj
b2RlYywgMHgwZCwgMzw8MiwgMCk7IC8qIHNwZWFrZXIgdW5tdXRlICovDQo+ICB9DQoNCltTZXZl
cml0eTogTWVkaXVtXQ0KU2hvdWxkIGNsZWFyaW5nIENPRUYgMHgwZCBiaXRzIDM6MiBiZSBzY29w
ZWQgdG8gdGhlIGFmZmVjdGVkIEhQIFBhdmlsaW9uIG1hY2hpbmVzIHJhdGhlciB0aGFuIGFwcGxp
ZWQgdW5jb25kaXRpb25hbGx5IGluIGFsYzIyNV9pbml0KCk/DQoNCmFsYzI2OV9wcm9iZSgpIHVz
ZXMgYWxjMjI1X2luaXQoKSBmb3IgZWlnaHQgY29kZWMgSURzIGFjcm9zcyBmb3VyIGZhbWlsaWVz
IChBTEMyMTUsIEFMQzIyNSwgQUxDMjQ1LCBhbmQgQUxDMjg3KSwgYW5kIGFsY19pbml0KCkgcnVu
cyBpdCBvbiBwcm9iZSBhbmQgcmVzdW1lIG9uIGFsbCBPRU0gcGxhdGZvcm1zLiAgQUxDMjY5X1RZ
UEVfQUxDMjg3IGFuZCBBTEMyNjlfVFlQRV9BTEMyNDUgYWxyZWFkeSBkaXZlcmdlIGhlcmUgYnkg
c2tpcHBpbmcgYWxjMjg1X2hwX2luaXQoKS4NCg0KRXhpc3RpbmcgSFAgUGF2aWxpb24gQUxDMjk1
IGZpeGVzIGZvciBDT0VGIDB4MGQgKHN1Y2ggYXMNCkFMQzI5NV9GSVhVUF9IUF9QQVZJTElPTl9Y
MzYwKSB1c2UgcGVyLW1hY2hpbmUgcXVpcmtzIGluIGFsYzI2OV9maXh1cF90YmwuDQpDbGVhcmlu
ZyB0aGVzZSBiaXRzIGdsb2JhbGx5IHJpc2tzIGFmZmVjdGluZyBvdGhlciBjb2RlYyBmYW1pbGll
cyBvciBub24tSFAgYm9hcmRzLCB3aGlsZSB0aGUgY29tbWl0IG1lc3NhZ2Ugb25seSBtZW50aW9u
cyB0d28gSFAgbW9kZWxzLg0KDQpJZiB0aGlzIGdsb2JhbCBjaGFuZ2UgaXMgaW50ZW50aW9uYWwg
YW5kIHNhZmUgYWNyb3NzIGFsbCBlaWdodCBjb2RlY3MsIHRoZSBjb21taXQgbWVzc2FnZSBzaG91
bGQgc3RhdGUgdGhhdDsgb3RoZXJ3aXNlLCBjb25zaWRlciBzY29waW5nIGl0IHRvIHF1aXJrIGVu
dHJpZXMgaW4gYWxjMjY5X2ZpeHVwX3RibCBvciBnYXRpbmcgaXQgYnkgY29kZWMgdmFyaWFudC4N
Cg0KLS0NClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8xZDY0OWJkY2NhOGE0NGQ1OTI2NjhlNDkyOTllMDk4YkByZWFsdGVrLmNvbT9wYXJ0PTENCg==
