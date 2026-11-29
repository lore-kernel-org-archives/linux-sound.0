Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973416;
	b=Q/cfuofYMR7JlalItR8zlkJwoCZwv8uyqorBpAp+5ju5DZoMwb37f0nrCPyfpJe3Q3U0
	 XGXJvhxKPIueZt37o4PCp10cWc9CIhj0UaBbD/OEK7u6fB0Y5AaEmJOp/Q4IivUVehbJE
	 V5refNnL8LmWxA93sErJqYMQbiuuq/u8LEFEcqkhFYjEh8Ut/Wyi5CGw4BOBEnRWQOUT8
	 4m5ytydSdfPeSLLtKp19+grdxshjbVpi4n4f6OSNW6yhg64Iy2K5CVYX9j8KV/jgeiObt
	 xMSWo9cf4x8FcpLYjWWMnwugCgLC76uLxGgg8aDx0Xznosfa021HixFqsu3/SYqpeig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973416;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6cLKy2pPrQVGN8g9h3vEVN8wb/R3lIfmfa42Fg7qa1Q=;
	b=GyUrv+dbIzDFxjUTsKd0vuGyJZ1tNIlHp4fX7yphDAh1jhHKIrxVgd/9Bnhr+hn+Pnn8
	 DpIJzQTHtx5Dfv4Gz0Hvo0mf5nJfIO1gpeyaH6sVj9VdTr94Y2GKJUvP4hJMmsbH3Zlr5
	 T1gLXzt/Gh3L7Vwqpu2Gv7QUrNYK9HGVR+tSDkoi3vcBRXWvuBXWxWoMSHhF7qNL6kZEK
	 WkCfzwFDjfGvRDxdTVpudJ4vs2iMNOpYC1JoYwvlP68AUItUgx4uUBoUGTQPuzsOkb5CE
	 UuYEnz7YlH0joeA+Fd1iqsv2NpT7I/hl/jaYeXzg03mjP6FjTZGBqOjXTFeYZpdABSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=WfEMY3mD;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F42606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 17:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F42606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=WfEMY3mD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1795973412; x=1796232612;
	bh=6cLKy2pPrQVGN8g9h3vEVN8wb/R3lIfmfa42Fg7qa1Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=WfEMY3mDCXzUznZwc27uY6SJpITnKZ1b0SG2d5FuuDhEKe5IDmcBxtrg2KVFIiIyG
	 Bp6+xF3ohNum3izply5fX9g96YkYyD0nqJ+yoGz0T7w0B/KMzwinUJxSBdEahnqO31
	 J5k9dWuEh8ziALMbx6w0KhPwywbzsiaBI0Ov3L8XXztIGP6HtZVm1xuITnXx23dGwz
	 elI7HDPVRDPXf2YH8nKNTHMjSASmQX0JzgBbUlb0zmi9uCvs5hLUDFDgQlZFlpiLsz
	 IQXqLGf5cVVL6F5/GdEdExVLkYqjRzYrkSDvuU92yVwE0M3/IS0vnaQyh5PNPKaPE/
	 xFOCB7qEDKANg==
Date: Sun, 29 Nov 2026 17:30:05 +0000
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
From: hristogochev@protonmail.com
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, bo liu <bo.liu@senarytech.com>
Subject: Re: ALSA: hda/conexant: No sound on Lenovo ThinkPad E14 Gen 8 (SN6140, 17aa:513e)
Message-ID: <n_RG62GlLzRhqmog2CCL0i_PiRe3XZPWayEoHCnriHsNtiLUfJ-sfmVwig1-Xsmi1ZBWWs3GLke4Tz0J1OOeVnR-1S3DsUB1v-a4bljvVlk=@protonmail.com>
In-Reply-To: <EnSgsr21Lc-uNXkWuzNkdUsEdHJFDhBcIwbAR_hTx4gGtd0d1JkXSrfwTzOk1rQo5G9u5ArDLEsM8m7LbP1ZZne4s-qGUYM5jyKzLt3djbc=@protonmail.com>
References: <EnSgsr21Lc-uNXkWuzNkdUsEdHJFDhBcIwbAR_hTx4gGtd0d1JkXSrfwTzOk1rQo5G9u5ArDLEsM8m7LbP1ZZne4s-qGUYM5jyKzLt3djbc=@protonmail.com>
Feedback-ID: 104639756:user:proton
X-Pm-Message-ID: a56a7c26a77c753da399a25ce41f75ecbbfdeaf1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

Additional information: the issue occurs with BIOS R3AET28W (1.02),
2026-03-13.

Thanks,
Hristo Gochev

