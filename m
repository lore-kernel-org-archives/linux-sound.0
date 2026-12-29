Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527765;
	b=gNh9whsdL93iLiNDDlEjwS4mKRo0AnB8DUQMvS7a9WQ5j4EzN3wkzHPfCmomAU6fUv+O
	 5u1v+8Ay1Q9kmV5DtgNjon8XPwRSoysJfCUdVtTsuxmFNal8dntK0BAcqd8xUHBZeePLr
	 DNn1dgdX90su+oSiRXrfZO2faJLoyYBt8bcmfGMR3kdwfnNdMzd8DbLpiP0HFkA1OPXoV
	 uKv0ARcEcrGTVbU2Sc3W7u+UoblrsNJYpOzkxKVWwOaNS349w6cWD/NLGROcUi5kHW4I7
	 dGIo3Plf0zSq9xsSJuKWe/0tMcST9CzGc8Xj2nBVWGh8V9evp81ZRBhFvQGeS4CeHYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527765;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=54NvW5lT1T2N6yEquZjltNTwGs5K7xuQfp9YUuu0gws=;
	b=un3sCSXXdbj8SqSLBWqi0WgzExygxH3KqGqQtUBzBTs4Mzl2D7lpgKcnJr+768gHgeR5
	 eifM2p+XBjx5F29iUxJS4tphcdC+M7k+KPAGBaDKrTWf4joHNinOEqvuSmqQikkcYrIXE
	 uh2X+87agdnUz2w9TQxwzrPZ64wd5Fw6oLbnMO+XkGSq1OXvIBRLGH6ct53xoj8giC5eV
	 Vb5O+2Dlva6zplye8+dUoXXPZ+Im6kCOS0hMpZLpQIgFr3hjpx2EUvlCwRATgdPVkLIt/
	 QxMW7JKMIy5U0kAXWmxoQxzhPmLIsGiht2Dyl5vvSQzBa9BQ6dlW4pgCHgE4ppUCW9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IAr+jEKc;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCDF606A685;
	Tue, 29 Dec 2026 07:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCDF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IAr+jEKc
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT72JQ703080297, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798527740; bh=54NvW5lT1T2N6yEquZjltNTwGs5K7xuQfp9YUuu0gws=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=IAr+jEKcRGY7/9ZvzFRLziU3nxGtNcCICtmL19KfEBfqxZuH8ytGq6TWPADCivdYh
	 OMIM5e5Cxux3eyhl/3Sv/9qLsYKbqAFHxR+YV+PFqnr2+YJrncyf8UbH92+BiPUaU2
	 1a3RZTFrlLvbd5EL2X7zwJkQBCAQ4sB0l+ebvqaBvgpM3kdrntuOybcUcQv7BS6Itj
	 thg7k7p63EAgurKuWF54Os5ZvVHVBxnpdaS/K+UfZLVgyqHMOuQvjXwykmdCejr/uS
	 Ui4pbihzZTNKRB3/jLzXYFcNQ5odiZIJsz2BERQ6yr26XF1iKEVYNLb1mGXvdD5ii6
	 ATZ4eChgEKO8A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT72JQ703080297
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 15:02:20 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 15:02:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 15:02:19 +0800
From: Kailang <kailang@realtek.com>
To: David Diaz Fernandez <davidiazfz@gmail.com>, "tiwai@suse.com"
	<tiwai@suse.com>, "perex@perex.cz" <perex@perex.cz>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion x360
 14m-dh1xxx (ALC295, codec SSID 103c:866e)
Thread-Topic: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion x360
 14m-dh1xxx (ALC295, codec SSID 103c:866e)
Thread-Index: AQHdl04zWVigKUrUh0uWSNjJjoMRLbdzlbgA
Date: Tue, 29 Dec 2026 07:02:19 +0000
Message-ID: <a75e47b8011a431099707a5f09f37a5a@realtek.com>
References: <F899D480-EDED-4992-8935-82846480C2FE@getmailspring.com>
In-Reply-To: <F899D480-EDED-4992-8935-82846480C2FE@getmailspring.com>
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

SGkgRGF2aWQsDQoNCkNvdWxkIHlvdSB0ZXN0IGFnYWluIHdpdGggYmVsb3cgdmVyYj8NCg0KW3Zl
cmJdDQogIDB4MjAgMHg1MDAgMHgwZA0KICAweDIwIDB4NDAwIDB4YTAyMw0KDQoweDBkIDogMHgz
MDAwICB0aGlzIHZhbHVlIHdhcyB3cm9uZy4NCg0KQlIsDQpLYWlsYW5nDQoNCi0tLS0tT3JpZ2lu
YWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBEYXZpZCBEaWF6IEZlcm5hbmRleiA8ZGF2aWRpYXpmekBn
bWFpbC5jb20+IA0KU2VudDogVHVlc2RheSwgRGVjZW1iZXIgMjksIDIwMjYgMTI6MzcgUE0NClRv
OiB0aXdhaUBzdXNlLmNvbTsgcGVyZXhAcGVyZXguY3oNCkNjOiBsaW51eC1zb3VuZEB2Z2VyLmtl
cm5lbC5vcmc7IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7IEthaWxhbmcgPGthaWxhbmdA
cmVhbHRlay5jb20+DQpTdWJqZWN0OiBbQlVHXSBBTFNBOiBoZGEvcmVhbHRlazogTm8gc3BlYWtl
ciBvdXRwdXQgb24gSFAgUGF2aWxpb24geDM2MCAxNG0tZGgxeHh4IChBTEMyOTUsIGNvZGVjIFNT
SUQgMTAzYzo4NjZlKQ0KDQoNCkV4dGVybmFsIG1haWwgOiBUaGlzIGVtYWlsIG9yaWdpbmF0ZWQg
ZnJvbSBvdXRzaWRlIHRoZSBvcmdhbml6YXRpb24uIERvIG5vdCByZXBseSwgY2xpY2sgbGlua3Ms
IG9yIG9wZW4gYXR0YWNobWVudHMgdW5sZXNzIHlvdSByZWNvZ25pemUgdGhlIHNlbmRlciBhbmQg
a25vdyB0aGUgY29udGVudCBpcyBzYWZlLg0KDQoNCg0KSGkgVGFrYXNoaSBhbmQgQUxTQSBkZXZl
bG9wZXJzLA0KDQpUaGUgaW50ZXJuYWwgc3BlYWtlcnMgb24gbXkgSFAgUGF2aWxpb24geDM2MCAx
NG0tZGgxeHh4IGFyZSBvZnRlbiBzaWxlbnQgb24gTGludXguIFdpcmVkIGhlYWRwaG9uZXMgYWx3
YXlzIHdvcmssIGFuZCB0aGUgc3BlYWtlcnMgd29yayBpbiBXaW5kb3dzIG9uIHRoZSBzYW1lIG1h
Y2hpbmUuDQoNCkhhcmR3YXJlIGFuZCBrZXJuZWw6DQogIE1vZGVsOiAgICAgICBIUCBQYXZpbGlv
biB4MzYwIENvbnZlcnRpYmxlIDE0bS1kaDF4eHggKGJvYXJkIDg2NkUpDQogICAgICAgICAgICAg
ICBleGFjdCBtb2RlbCAxNG0tZGgxMDAzZHgsIFNLVSA3VVQ0OFVBDQogIEJJT1M6ICAgICAgICBG
LjA4DQogIENvZGVjOiAgICAgICBSZWFsdGVrIEFMQzI5NSwgY29kZWMgU1NJRCAxMDNjOjg2NmUN
CiAgUENJIFNTSUQ6ICAgIGxvZ2dlZCBieSB0aGUgZHJpdmVyIGFzIDEwM2M6MDAwMA0KICBLZXJu
ZWw6ICAgICAgNy40LjAtNi1jYWNoeW9zIChkaXN0cmlidXRpb24ga2VybmVsLCBub3QgdmFuaWxs
YSkNCg0KICBzbmRfaGRhX2NvZGVjX2FsYzI2OSBoZGF1ZGlvQzBEMDogQUxDMjk1OiBwaWNrZWQg
Zml4dXAgIGZvciBQQ0kgU1NJRCAxMDNjOjAwMDANCg0KVGhpcyBsb29rcyBsaWtlIHRoZSBwcm9i
bGVtIGFscmVhZHkgZml4ZWQgZm9yIGNvZGVjIFNTSUQgMTAzYzo4NDg2IHdpdGggQUxDMjk1X0ZJ
WFVQX0hQX1BBVklMSU9OX1gzNjAuIEkgZm91bmQgbm8gZW50cnkgZm9yIDEwM2M6ODY2ZSBpbiB0
aGUgY3VycmVudCBtYWlubGluZSBvciBzb3VuZC5naXQgZm9yLW5leHQgYWxjMjY5LmMuDQoNCldo
aWxlIHRoZSBzcGVha2VycyBhcmUgc2lsZW50LCB0aGUgUENNIHN0cmVhbSBpcyBydW5uaW5nLCBw
aW4gMHgxNCBpcyB1bm11dGVkIHdpdGggRUFQRCBzZXQsIGFuZCBhbGwgbWl4ZXIgbGV2ZWxzIGFy
ZSB1cC4gUmViaW5kaW5nIHNuZF9oZGFfaW50ZWwgZG9lcyBub3QgaGVscC4NCg0KSSB0ZXN0ZWQg
dGhlIHR3byBDT0VGIHdyaXRlcyBmcm9tIHRoYXQgZml4dXAgc2VwYXJhdGVseSAoTklEIDB4MjAp
Og0KDQogIENPRUYgMHgwNyAgIENPRUYgMHgwZCAgIFNwZWFrZXJzICAgSGVhZHBob25lcw0KICAw
eDAyMDAgICAgICAweGEwMmYgICAgICBzaWxlbnQgICAgIGNsZWFuICAgICAgIChvcmlnaW5hbCB2
YWx1ZXMpDQogIDB4MDIwMCAgICAgIDB4MzAwMCAgICAgIHdvcmsgICAgICAgY2xlYW4NCiAgMHg3
NzcwICAgICAgMHhhMDJmICAgICAgc2lsZW50ICAgICBmYWludCB3aGluZQ0KICAweDc3NzAgICAg
ICAweDMwMDAgICAgICB3b3JrICAgICAgIGZhaW50IHdoaW5lDQoNCk9uIHRoaXMgbW9kZWwgQ09F
RiAweDBkID0gMHgzMDAwIGlzIGVub3VnaC4gQ09FRiAweDA3ID0gMHg3NzcwIGRvZXMgbm90IGhl
bHAgdGhlIHNwZWFrZXJzIGFuZCBhZGRzIGEgZmFpbnQgY29uc3RhbnQgd2hpbmUgaW4gdGhlIGhl
YWRwaG9uZXMsIHNvIHRoZSBleGlzdGluZyBmaXh1cCB3b3VsZCBub3QgYmUgYSBnb29kIG1hdGNo
IGFzIGl0IGlzLg0KDQpJIG5vdyBsb2FkIHRoaXMgdGhyb3VnaCB0aGUgc25kX2hkYV9pbnRlbCAi
cGF0Y2giIG9wdGlvbiwgYW5kIGl0IHdvcmtzIGFmdGVyIGEgZHJpdmVyIHJlbG9hZDoNCg0KICBb
Y29kZWNdDQogIDB4MTBlYzAyOTUgMHgxMDNjODY2ZSAwDQoNCiAgW3ZlcmJdDQogIDB4MjAgMHg1
MDAgMHgwZA0KICAweDIwIDB4NDAwIDB4MzAwMA0KDQpBbiBlYXJsaWVyIHZlcnNpb24gdGhhdCBh
bHNvIHNldCBDT0VGIDB4MDcgd29ya2VkIGFmdGVyIGEgcmVib290Lg0KDQpOb3QgdGVzdGVkOiBh
IHZhbmlsbGEga2VybmVsLCB0aGUgQUxDMjk1X0ZJWFVQX0hQX1gzNjAgY2hhaW4gb24gdGhpcyBt
YWNoaW5lLCBhbmQgYW55IGtlcm5lbCBwYXRjaC4gSSBoYXZlIG5vdCBidWlsdCBvbmUuDQoNClRo
ZSBDYWNoeU9TIGFsYzI2OS5jICh0YWcgY2FjaHlvcy03LjQuMC01KSBkaWZmZXJzIGZyb20gdjcu
NCBvbmx5IGJ5IGFkZGVkIFNhbXN1bmcgTUFYOTgzOTAgZW50cmllcy4NCg0KQ291bGQgeW91IGFk
ZCBhIHF1aXJrIGZvciBjb2RlYyBTU0lEIDEwM2M6ODY2ZSB0aGF0IHNldHMgb25seSBDT0VGIDB4
MGQ/DQpJIGNhbiB0ZXN0IGEgcGF0Y2guDQoNCkF0dGFjaGVkOg0KICBhbHNhLWluZm8udHh0ICAg
ICAgICAgICAgICAgICB0YWtlbiB3aXRoIHRoZSB3b3JrYXJvdW5kIGFjdGl2ZQ0KICBjb2RlYy1z
aWxlbnQtd2l0aC1jb2Vmcy50eHQgICBjb2RlYyBkdW1wIHdpdGggQ09FRnMsIHNwZWFrZXJzIHNp
bGVudA0KDQpSZWxhdGVkIHJlcG9ydCBhbmQgcGF0Y2g6DQogIGh0dHBzOi8vcmF0YXRvc2tyLnJ1
bi9hbHNhLWRldmVsLzIwMjYvMDMvMTA3MzEyMzAvdA0KICBodHRwczovL2xrbWwuaXUuZWR1LzI2
MDcuMi8wMDE5NS5odG1sDQoNClRoYW5rcywNCkRhdmlkDQo=
