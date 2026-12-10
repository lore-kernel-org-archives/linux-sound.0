Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902237;
	b=B2pkuPMM+Z0bJ2e0dJ0UnM0OceusqXM+zcEuFulQDYICT44NNAui6eZw9Mg4FXa8G/X5
	 WfJj56/F7aIeyIAdFtB2R6tdWpfE8Wbd2K7a9PeFAyRa96/eYMuY1GIdREZDfcbDKSXG7
	 vwH9o9cGP0CjE3Tjsy2VZtbMcBQ5CQTPWyjMc4gjgiRt/qGgOlvt0S6FW4zddL9oOpEuV
	 Qw49Qoag1Afae+HnvCPLj5AnxJMV/HTZsbCSqdrzfcZJv9n34ewoSrwEu9nxVduOrAyjt
	 fNm6CUtmZ0YtsWiOX0NlB82EDIUZM5NAbcaSu75p0vjjQ9hauO0Xl4hAsEmwvsHdndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902237;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=vCcUyH4FgWcmykEKUsAcZaxod6W+LRbGzMkW2TKqeco=;
	b=VwDBh0JW+gusQl3Jo+UuoGJxHjTsNrCnI4pO6DI3UUjtI9/0ynBeSOGVwS4StP/zjsbo
	 Y0AnZGnYiUT+yPZo/bQzgx5Vyf8KfoYMSqRhqmhZYGCDEZNLlvATm6CVXEtv520nbYbvH
	 6H1G2c+V49+EIFK42C4vdsYhOxZCK1k7rcHeFf1XRsikZgRcb2CBCmt4g99OiXBMCKWMk
	 2BUDNz4P0obovqWYBXZtUmSSwT/Ba2iL1RpNdxiD2cQfTM7+R51Bxu62wKAqmmwLIR68e
	 QlaQGJ0QH1t6tFuD89zb01iFtosVki8uGJtV4VYYXdli6SN24Yrqo5ERV958UMVxptQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=fail reason="signature verification failed" header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Q03FSCiC;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5956A606A31D;
	Thu, 10 Dec 2026 11:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5956A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Q03FSCiC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=Bj5Vybaa3sFp89HXnl/zkS/X/RVhf713+wVw
	UwcZyaY=; b=Q03FSCiCBCOWHcoPRlnhnQXTa9qrhvrrJObuSNlI8ovsA4Hem/pE
	hOSgXAkNYSg4LbEcphn1BqZnJ9NJtNA7iFJEDP+rFQyT7QtnOFrCqWo35IdO0F39
	O/PgFguLCAX5mIvpB9bYJEiGsIaRWhMfaC9BUzrGjNSHlz+QRGFLS9k=
Received: from xiaqinghuan$mail.ustc.edu.cn ( [114.214.183.134] ) by
 ajax-webmail-mailweb2024 (Coremail) ; Thu, 10 Dec 2026 19:30:16 +0800
 (GMT+08:00)
Date: Thu, 10 Dec 2026 19:30:16 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
To: "Marco Giunta" <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
	devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
	perex@perex.cz, robh@kernel.org, tiwai@suse.com
Subject: Re: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic
 AW88461 speaker amplifier driver
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.3-cmXT6 build
 20250609(354f7833) Copyright (c) 2002-2026 www.mailtech.cn ustccn
In-Reply-To: <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
 <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn>
X-Coremail-Locale: zh_TW
X-CM-TRANSID:3ZYKCgDXRZpIjRprTOUWAA--.56178W
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQ81g
	BesA
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

dW5kZXJzdG9vZCxpJ2xsIGtlZXAgaXQgYnJpZWYgYW5kIGNvbmNpc2UsYW5kIGNoZWNrIHRoZSBk
cmFmdCB0d2ljZSBiZWZvcmUgc2VuZGluZy50aGFuayBhZ2FpbiBmb3IgeW91ciBlbmdhZ2VtZW50
IGFuZCBwYXRpZW5jZQoKMjAyNi0xMi0xMCAxNzo1Nzo1NiAiTWFyY28gR2l1bnRhIiA8bWFyY29f
Z2l1bnRhQG91dGxvb2suaXQ+IOWvq+mBk++8mgo+IEhpIFFpYW5odWksIGdvb2QgdG8ga25vdyB3
ZSBhZ3JlZS4gQSBmZXcgcmVtYXJrcy4NCj4gDQo+IDEuIFlvdSBtZW50aW9uZWQgdXNpbmcgZGV2
bV9yZWd1bGF0b3JfZ2V0X2VuYWJsZV9vcHRpb25hbCgpIGZvciBkdmRkLg0KPiBVc2UgZGV2bV9y
ZWd1bGF0b3JfZ2V0X2VuYWJsZSgpIGluc3RlYWQsIGFzIGF3ODgyNjEgZG9lcy4gRFZERCBpcyBh
bHdheXMNCj4gcHJlc2VudCBvbiB0aGlzIGNoaXA7IHRoZSBvcHRpb25hbCB2YXJpYW50IGlzIGZv
ciBib2FyZHMgd2hlcmUgaXQgbWF5IGJlDQo+IGFic2VudC4NCj4gDQo+IDIuIElmIHlvdSBtYWtl
IHJlc2V0LWdwaW9zIG9wdGlvbmFsIGluIHRoZSBiaW5kaW5nLCBzd2l0Y2ggdG8NCj4gZGV2bV9n
cGlvZF9nZXRfb3B0aW9uYWwoKSBmb3IgYW1wLT5yZXNldCBmb3IgY29uc2lzdGVuY3ksIHNpbWls
YXJseSB0bw0KPiBhdzg4Mzk5LiBUaGVuIHlvdSBjYW4gZS5nLiBza2lwIHRoZSByZXNldCB0b2dn
bGUgYW5kIGl0cyBzbGVlcCBkZWxheXMgd2hlbg0KPiB0aGUgcmVzZXQgR1BJTyBpcyBhYnNlbnQs
IGFzIGF3ODgzOTkgZG9lcy4NCj4gDQo+IDMuIEZpbmFsbHksIGFub3RoZXIgY29tbWVudCBhYm91
dCBBSSB1c2FnZS4gSSdtIG5vdCBhbiBhbnRpLUFJIHBlcnNvbjoNCj4gaXQncyBhIHVzZWZ1bCB0
b29sIGFuZCBJIHVzZSBpdCBteXNlbGYuIEJ1dCB5b3UgY2xlYXJseSByZXBsaWVkIHRvIG1lDQo+
IGJ5IGNvcHktcGFzdGluZyB5b3VyIGFnZW50J3Mgb3V0cHV0OiBJIGNhbid0IGhlbHAgYnV0IG5v
dGljZSBteSAqZXhhY3QqDQo+IHdvcmRpbmcgcGFycm90ZWQgYmFjaywgYW5kIHRoZSBjbGFzc2lj
IExMTSAieW91J3JlIHJpZ2h0IiBtdWx0aXBsZSB0aW1lcy4NCj4gWW91ciByZXBsaWVzIHJlYWQg
bGlrZSBhIGNoYXRib3QgdmFsaWRhdGluZyBpdHMgdXNlciwgbm90IGFuIGFjdHVhbCBodW1hbg0K
PiBlbmdhZ2luZyB3aXRoIGEgcmV2aWV3Lg0KPiBQbGVhc2UgZG9uJ3QgdHJlYXQgbWUgbGlrZSBT
YXNoaWtvLiBVbmxpa2UgdGhlIGJvdCwgSSBzcGVudCBob3VycyBvZiBteQ0KPiBmcmVlIHRpbWUg
b24gdGhpcyByZXZpZXc6IEkgY3Jvc3MtY29tcGFyZWQgbXVsdGlwbGUgZGF0YXNoZWV0cywNCj4g
dXBzdHJlYW0gYW5kIGRvd25zdHJlYW0gZHJpdmVycywgYW5kIHdlbnQgdGhyb3VnaCB0aGUgY29t
bWl0IGhpc3RvcnkNCj4gYW5kIExLTUwgZm9yIHJlbGV2YW50IHByZWNlZGVudHMuDQo+IFlvdSBh
bHJlYWR5IGFkbWl0dGVkIHRoZXJlIGlzIG5vIHNvdXJjZSBmb3IgdGhlIHJlZ2lzdGVyIHdoaXRl
bGlzdCwNCj4gd2hpY2ggbWVhbnMgaXQgd2FzIGludmVudGVkLCBpLmUuIEFJIGhhbGx1Y2luYXRp
b24gdGhhdCB3ZW50IHVucmV2aWV3ZWQ7DQo+IGFuZCB0aGUgSTJTRU4vSTJTU1IgbWl4LXVwIGNv
dWxkIGhhdmUgYmVlbiBjYXVnaHQgYnkgcmVhZGluZyB0aGUNCj4gZGF0YXNoZWV0LCB3aGljaCBh
bnkgcmVjZW50IG1vZGVsIGNhbiBwYXJzZSBmcm9tIHRoZSBQREYuIFNvIEknbQ0KPiB3b25kZXJp
bmcgZXhhY3RseSBob3cgeW91IHVzZWQgQUksIGFuZCBtb3JlIGltcG9ydGFudGx5IGhvdyB5b3Us
IGluDQo+IHlvdXIgb3duIHdvcmRzLCAicmV2aWV3ZWQgZXZlcnkgbGluZSBhbmQgY2hlY2tlZCBl
dmVyeSBjbGFpbSIuDQo+IEknbSBhbHNvIHN1cnByaXNlZCBieSB0aGUgYXBwcm9hY2ggaXRzZWxm
OiBJIHdvdWxkIGhhdmUgZXhwZWN0ZWQgeW91IHRvDQo+IHVzZSBBSSB0byBwb3J0IHRoZSB1cHN0
cmVhbSBhdzg4MjYxIGRyaXZlciAod2l0aCBhdzg4Mnh4IGFzIGEgcmVmZXJlbmNlKQ0KPiByYXRo
ZXIgdGhhbiB0byB3cml0ZSBhIG5ldyBkcml2ZXIgZnJvbSBzY3JhdGNoLiBUaGlzIGlzbid0IHdy
b25nIHBlciBzZTsNCj4gaXQgc2ltcGx5IG1lYW5zIHRoYXQgbm93IHRoZXJlIGFyZSBzZXZlcmFs
IHRoaW5ncyB0byBmaXggdGhhdCBjb3VsZCBoYXZlDQo+IGJlZW4gY29ycmVjdCBmcm9tIHRoZSBz
dGFydC4NCj4gT2YgY291cnNlIHlvdSBkb24ndCBvd2UgbWUgKG9yIGFueW9uZSBlbHNlIGluIHRo
ZSBrZXJuZWwgY29tbXVuaXR5KQ0KPiBhbnl0aGluZywgYnV0IHRoZSBjb252ZXJzZSBpcyBhbHNv
IHRydWU6IGlmIGZ1dHVyZSByZXBsaWVzIHJlYWQgbGlrZQ0KPiB0aGlzIG9uZSwgSSB3b24ndCBz
cGVuZCBtb3JlIHRpbWUgcmV2aWV3aW5nIHlvdXIgcGF0Y2hlcy4NCj4gSWYgSSdtIHdyb25nIGlu
IGFueSBwYXJ0IG9mIHRoZSBhYm92ZSBhc3Nlc3NtZW50LCBvZiBjb3Vyc2UgZmVlbCBmcmVlIHRv
DQo+IGNvcnJlY3QgbWUuIFBsZWFzZSBrbm93IHRoYXQgdGhpcyBpc24ndCBtZWFudCBhcyBhIHBl
cnNvbmFsIGF0dGFjayBvciBhcw0KPiBhIHdheSB0byBkaW1pbmlzaCB5b3VyIGVmZm9ydHMsIGp1
c3QgYW4gYXR0ZW1wdCBhdCBhbiBob25lc3QgY29udmVyc2F0aW9uLg0KPiANCj4gQmVzdCByZWdh
cmRzLA0KPiBNYXJjbw0K
