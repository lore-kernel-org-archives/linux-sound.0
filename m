Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699459;
	b=fgqUDwNrDirEwoncK6OcFGSZyV1MkKeEzN3ib7D5bpGqbYECGZnJ7tq81IX5YWlXNv4O
	 UQ/rOF4u2g1w5ng3m0s4pqnJYq7IaxHd9kumdSOeqXPkYCdX6XmIf6AnnAUsSsyukc2CA
	 2kJ0kR6PqU0rhhfUVwypHTU7+xERoscdE8CS5mQW3W/GYzEeundXyvp8A2iHXEChlhzwD
	 SWU6qHnwRF65tyai4qQcJKc2T5UaCn1B8mdouClt146242kXjOclyozl89uPNNplbN+IF
	 JG1X5B9+6AUJLiruvEmNV81JyohVUP2vRKHqO2Pj4tHXOSzrbdy/auftd8ezQ0K2O8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699459;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 Accept-Language:Content-Language:X-MS-Has-Attach:x-originating-ip:
	 Content-Type:MIME-Version;
	bh=QoNnG4DWR6S6MOWSx5wV+oigU25OOA9iSSwXByKablU=;
	b=HNBN+7RLLZUwhChEIwvt32eD5Tdh3VwnJy71Ii9ZADlITebCTxD/DTu+I6t5KH6TQEdx
	 dvC7OYdarjoLuW6hIRiksWntTAQb365ZFs+dRz34P5swwNOkm2GDqyqzryR+tXu9hESKX
	 kPXY/SRCMwshvblJTKwX3IX7x/rffr4rEfJAO6NyIlA2gh+qqU3Lg3wjvGzeQXLPxepEC
	 ly864FOWrHap9Q/ojr8BNwiQMEMHT7IBmp8G2SfzC9Ik2VFG0yLuRsUalMnogYVHBRIxp
	 PwZai1t+86VpRorHb7Vg1ut3hqEruuVwKLZrYo+b73H2AJRH1N3WIJDg4i0XLNdZRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vqWi8afP;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EEC606A31F;
	Thu, 31 Dec 2026 06:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vqWi8afP
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV6hxNgB607216, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798699439; bh=QoNnG4DWR6S6MOWSx5wV+oigU25OOA9iSSwXByKablU=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type:MIME-Version;
	b=vqWi8afPxI1Klxhl7niKzw2c6s8TH3IcpMkcmRRQDoOe3l9uj8q+RTq5UN6LLMYxh
	 YR6BZjbo+SbZzyRGXD+4GLXlqfRCQVqEBMGwC8SqRysJa5ONIFxtRaxjC+U3UCcWyW
	 Rc6/Ay2wA0FZMCc6x68n2AaBd2VKfKrGHi7+G14mSTFCCjxBst4Cmi7CYjouf9z6hN
	 o7ZywkXqMZdTYzGwJ1Gni3blaKzDErku4qoL0GRFRfwwq6mFLto6AUXdCZGM8WWvH1
	 F7nMMZ/RMeggMr2HbANjVCSY5F7ZJ3LjG0xMlAHZBr5I+BRSf7O1w7UGBhzKGKHDqX
	 l8y/ESdbi0YHw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV6hxNgB607216
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 14:43:59 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 14:44:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 14:44:00 +0800
From: Kailang <kailang@realtek.com>
To: "Takashi Iwai (tiwai@suse.de)" <tiwai@suse.de>
CC: " (alsa-devel@alsa-project.org)" <alsa-devel@alsa-project.org>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Speaker no sound on  HP Pavilion platform
Thread-Topic: Speaker no sound on  HP Pavilion platform
Thread-Index: Ad2Y8fG6y4ooATeXQ5SygPoMrFowWQ==
Date: Thu, 31 Dec 2026 06:43:59 +0000
Message-ID: <1d649bdcca8a44d592668e49299e098b@realtek.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_1d649bdcca8a44d592668e49299e098brealtekcom_"
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--_002_1d649bdcca8a44d592668e49299e098brealtekcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Takashi,

HP Pavilion x360 14m-dh1xxx (103c:866e) codec:ALC295
HP Pavilion Power 15-cb0xx (103c:836b) codec:ALC295

Both platforms have the same issue: there is no sound from the speaker afte=
r booting up.
Take this patch will solve the issue.

BR,
Kailang


--_002_1d649bdcca8a44d592668e49299e098brealtekcom_
Content-Type: application/octet-stream; name="0000-alc295-hp-spk.patch"
Content-Description: 0000-alc295-hp-spk.patch
Content-Disposition: attachment; filename="0000-alc295-hp-spk.patch";
	size=1145; creation-date="Thu, 31 Dec 2026 06:43:37 GMT";
	modification-date="Thu, 31 Dec 2026 06:37:01 GMT"
Content-Transfer-Encoding: base64

RnJvbSAwM2E4YjFmMWI0NmMzOTEwZTYzMmUxNmJlZTBlZWU3MDgxZTAxYmUwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBLYWlsYW5nIFlhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+CkRh
dGU6IFRodSwgMzEgRGVjIDIwMjYgMTQ6MTQ6MTIgKzA4MDAKU3ViamVjdDogW1BBVENIXSAgQUxT
QTogaGRhL3JlYWx0ZWsgLSBTcGVha2VyIG5vIHNvdW5kIGZvciBIUCBQYXZpbGlvbiBwbGF0Zm9y
bQoKSFAgUGF2aWxpb24geDM2MCAxNG0tZGgxeHh4ICgxMDNjOjg2NmUpIGNvZGVjOkFMQzI5NQpI
UCBQYXZpbGlvbiBQb3dlciAxNS1jYjB4eCAoMTAzYzo4MzZiKSBjb2RlYzpBTEMyOTUKQm90aCBw
bGF0Zm9ybXMgaGF2ZSB0aGUgc2FtZSBpc3N1ZTogdGhlcmUgaXMgbm8gc291bmQgZnJvbSB0aGUg
c3BlYWtlciBhZnRlciBib290aW5nIHVwLgpUYWtlIHRoaXMgcGF0Y2ggd2lsbCBzb2x2ZSB0aGUg
aXNzdWUuCgpUZXN0ZWQtYnk6IERhdmlkIERpYXogRmVybmFuZGV6IDxkYXZpZGlhemZ6QGdtYWls
LmNvbT4KCQlJYnJhaGltIFZhdGFuc2V2ZXIgPGlicmFoaW12YXRhbnNldmVyQGdtYWlsLmNvbT4K
U2lnbmVkLW9mZi1ieTogS2FpbGFuZyBZYW5nIDxrYWlsYW5nQHJlYWx0ZWsuY29tPgoKZGlmZiAt
LWdpdCBhL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYyBiL3NvdW5kL2hkYS9jb2Rl
Y3MvcmVhbHRlay9hbGMyNjkuYwppbmRleCA0YzBkYTk4Y2ZlNDIuLmM3YTkzNzk5ZGM1OCAxMDA2
NDQKLS0tIGEvc291bmQvaGRhL2NvZGVjcy9yZWFsdGVrL2FsYzI2OS5jCisrKyBiL3NvdW5kL2hk
YS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYwpAQCAtNjU4LDYgKzY1OCw3IEBAIHN0YXRpYyB2b2lk
IGFsYzIyNV9pbml0KHN0cnVjdCBoZGFfY29kZWMgKmNvZGVjKQogCQlhbGNfdXBkYXRlX2NvZWZf
aWR4KGNvZGVjLCAweDRhLCAzIDw8IDEwLCAwKTsKIAkJYWxjX3VwZGF0ZV9jb2VmZXhfaWR4KGNv
ZGVjLCAweDU3LCAweDA0LCAweDAwMDcsIDB4NCk7IC8qIEhpZ2h0IHBvd2VyICovCiAJfQorCWFs
Y191cGRhdGVfY29lZl9pZHgoY29kZWMsIDB4MGQsIDM8PDIsIDApOyAvKiBzcGVha2VyIHVubXV0
ZSAqLwogfQogCiBzdGF0aWMgdm9pZCBhbGMyMjVfc2h1dHVwKHN0cnVjdCBoZGFfY29kZWMgKmNv
ZGVjKQo=

--_002_1d649bdcca8a44d592668e49299e098brealtekcom_--
