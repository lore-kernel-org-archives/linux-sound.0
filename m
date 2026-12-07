Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656210;
	b=uiAom4cTvU3X0RO/U/bj6sbNsmebqksI+akn55YO2DXjeF33u+vhBAwJhu6d9vzlPYRJ
	 dl7oOCTTOc7r3bey5Dr+Jk3WRBmSdxwG7mfdfPTxbiWPmOMTo6rlzYBXt9/38j2V6Swea
	 KIU9zT3SuBlKoj6TjelJOzCSxdDElbOyvuSj/cLzCspRArDCTh6hw2wXgL6+u6V4Gyadx
	 V97mqYxuQ+A/2DsrLGbcMr39cKtP9EKLhszKLgVLHHjkF/DK4jGG51ijR2G6UKL/rVh7v
	 OeR1QQqxmqEHdHUCU5ofvAEVyBvsnpuMWib9SGbqZMSoNqfu+MZrbRWx7ZK92YEp/Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=37E7pup6coPrnFVt5XoxcArgLeplCatr22rESQ7y46g=;
	b=fU+Q6sPjVTBf8txczcybRKmgQY5iAym8fhjioE7HHFrTx0Gp08m5MluTISJUBh8WTxc8
	 7jmQCyxdlj3jR2FKMOKOBEXAOkMLuztcaSV5if1Nb7RDx6xew6jV0DfOZBPxzIYfkOqJz
	 Jwqk95qm3YoXgvsGv7r2ynWQdnWEJTemWDJDKABpx172026zKMoPQ783shuns5/CJLMmu
	 S7Wb6dXJ51y9cLw+ocksw8egQoh9j4+x2bKlCc6O8MjVPAO35AJ5FRAh0EmOO9ZqNT884
	 47YXeaTuOuU3Pix6DEtbmUYuvdvATqiquEn9oeDcGtiAor6rTY56+USjkBSTjc6QZyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqDKKmcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73197606A6AD
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73197606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqDKKmcd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2891320f8f.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 07:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656207; cv=none;
        d=google.com; s=arc-20260327;
        b=pgb87f24eBFPzNIQHPXQDd2OdlAalY6Vyk2GpLKMHh5wGk2HktzAwoeylH7WllEHTb
         eOEJDyyzBtcFOQlUK3Y0xcNVgFwAdQPo87ucd1xR7bjhOmY44Oc+jHhqLz2rk/3LGNKE
         gUbjnjER77aXvT8/ZHoAipl4YucuDV4e6qDiwZAKpaUle+wTjhZgPafxcHwQ+ReAblJf
         URRhZFQJyWcw4odHF9PUCEHEoiy8P/Dm7kD4m4CkPkd9vNfNH/sm/+BIMm3eWg1qCgfK
         YDU0btoiKWBF6sz2oA4mxWjxtCdFTTLSBVwyaw6YWmOjqDGG8cQA8Aca4ErTNDECrXG1
         mrfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=37E7pup6coPrnFVt5XoxcArgLeplCatr22rESQ7y46g=;
        fh=V8W0TViz8XU8Pp8/scINkR8Za+A0ROkPCVAQr2owVZg=;
        b=RVeGUSPE7o3w9EDGuRQZY582siStdyXHDKgHWA69tioMbIo1mzWr4ctrG8NNtidagO
         ZoEIJcMXxvhqTyey23Dz559tLRcQ/gusOggnOWYIszQoYE6TB0g1myLxx7hrI8nhFJJN
         u0/mT9m+kKxsXJXCDkTzekK82iv7TASP9K07/gRQ0G8f9fJkaB6XcLBvARs0L+gycuj/
         Nj1+StESztKlxeFA1C974vpw+HiOw7W1DvXWtnNqnxwWxn7qXykDCUwkgFqdHrokmLMj
         D/LbjS4fr2qhjj4pfrCCddVumFPRvmzliaGfTuK1f2ApBXRJnnwdGCJajw2m5inrKvtO
         HvdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656207; x=1797261007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37E7pup6coPrnFVt5XoxcArgLeplCatr22rESQ7y46g=;
        b=pqDKKmcdMeav0+dpL64dY2Gky52560FIAcTRJ/WJ2f0yPwpTxdxHJ1iw2/2sZCqw00
         KREp2IVF3b8sBSyph2i705EBOmT63/WvgUicCc7ojIXVeU51WUBf73IDvAgHJgP6JBKu
         edqJQf8BOEsFxG8VQeqCz1lZ4bvdHlguxuhQqoJE0kX0QPBRTlNFC71G8XcNVAzEuxYJ
         +mGr31a6G1twyETDm/w3+XNjZTzceKbIdWFUUidrvCenDWBI5fzCdeonV2WQlIRfnftO
         cFFT99ga7Scv+SkHRJGgeXz0absE6f7VsJfJMCXmQk7QEtaOujQxlvW84OqTqNvEXtTQ
         6hdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656207; x=1797261007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=37E7pup6coPrnFVt5XoxcArgLeplCatr22rESQ7y46g=;
        b=SV6FWWZq147Pfd1TkUQ4tOCkV8k9ic/Q+UNhIsaJfRSAp0AZHt6Qk5s59IQjav45Ex
         U0RNn0MJR5q9mws0HBnIMN9M7ObzMc9yF8no2RJa6jqKXg3kSYziuW7fGx6h9+A7YF4K
         tX3i/g2XvoTwqtVxBzU77KZnpAF185ySleBYk1ZWTvOKYaS+9r9dIDYIERlK2vtj4Sg/
         be6ArNuOndsdvnOYqw8x+7t+nhb3jRxRwOmuEfg5jHJqYf0hW4CpFLvxccBZCbqtyXuR
         4RBDNrgM13bgKKO2PPyI64rfPlGYxNpqTI/hxpMHP5YYECqox1kXAAgA1rtLJnNABOFl
         hSqQ==
X-Gm-Message-State: AB4q+uHrN4pDxa3nyy3kttuKWcsaEYadA39/tWnnWjGx260XPD1p2RyS
	PRfDzSoMBqpHm8qgsbwK1bj9SwChXFZo0HtCqQDoMh0VijCT8TbNA0LLX/WUb4G7x3iOtILg46Q
	Qcq7YcqW39ydmASxnkzZ9lwoaqz0HyOg=
X-Gm-Gg: AZFdTZco8MEZYYBs/1ZiTvjPdlRKi1zm5Xs3aahf9mQhlgjiCwAUBJMQRiPY/Rp3JkO
	GdAXsbmgGVVjsCqztv04Blb3kdm2k2KcWLv+XQR/HFKjaqi3qEKYLj1+wKgvAwGPqxocOjWOgB4
	Z3d1w1R/RRRxGtIXasWToaJbMyZ0qwuSzXwIdE068dXpjfNgUY7SDDi0ukQMw201oRYsL6qNzRR
	VU+bfdmBmqi4stxR/yLMiqcm9xcsCTpo+xICcjkXiWIUe9bN7btpJGLrYR/nRLvb3LzOKjuqJrj
	NlZx3FYD2kmH8r6z1V7YxuxJgPQ151X3vMGNihaLnryB8qfgQQLYxLWrcSWYCXhPPa1chHxXG5J
	0yjKcokZ+wGdzi0IPN5+7gPpFTJF4z7gXmf21VKBJIQw9+SSK2qeB3b4KA/epTcTxeEgS/Phnby
	BH72+dQdJrBeKHqR8WuliCC/+bsGBdABwI9Rg/k5l8Zm7E3C808am0
X-Received: by 2002:a05:6000:24c7:b0:48e:f47:273c with SMTP id
 ffacd0b85a97d-4d1e263e9f3mr21540655f8f.8.1796656206590; Mon, 07 Dec 2026
 07:10:06 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?UHLDqW5vbT8gQWhtZWQ=?= <ahmedabdelmoumen05@gmail.com>
Date: Mon, 7 Dec 2026 15:09:55 +0000
X-Gm-Features: Aa3M54rCPIAh-FBST5QBRLZKwHKacVFUeqVVEBJaFFYUvOiwf5UXvT2i44JKrSU
Message-ID: <CAN+TWHTaUExs4iWMUYzUhTxA_MSQMpmcuZZqpR_DGHDBpZEUag@mail.gmail.com>
Subject: Re: [REQUEST] Add Reported-by tag to d9e82ee7fd51 - correction
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Takashi,

Sorry for the quick follow-up. I made an error in my previous email =E2=80=
=94
the correct email address for the Reported-by tag should be:

  Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>

Please use this one instead. Apologies for the confusion.

Thanks,
Ahmed Abdelmoemen
