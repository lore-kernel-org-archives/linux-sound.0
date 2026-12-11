Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978858;
	b=bDbDaCr9t+fbgTF9XrTMfVFslNfiHz7lnu2sNCIeZy7pCq9ln7ztuR8eJAprzTRRrIjD
	 BSV6CBcNqgbWjO28hFL5oRwYNSiIhFqF9c78kHapTE7R9tB/995gumvS+X4R3wYYXuJGC
	 dC7dmF8QYKmItz69ftz9VypgOD1YHseWsBoQ86eSSJVe1yKflt6dLeTakPs4neCqS+CFI
	 QSfQMqktncYIlq32a9otpVg4gYI5EaEQhXJwO/U0yjkSB2lejSkPqh4Hctq4p1EmN6734
	 oISP0qbWVOFH5TUR7GLUpgObD+Vfu8aGbt4LNIYy/MgnShweSJRsikrvOjJPyXUwT3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
	b=MoK0/TQsPGcx66+8DVncLy481mBsF54hFspKToCHWVdbaIJiyLR2MIst0CQGlwqsryao
	 jVy3aGdgqfrSDH72XtqVHRDum7pGwNhDeC/303gR5w/sUCJIMT0PtiBfkJQfIJfVfvOsN
	 y+lOKbZPNd4tnWWzVQYbYDcOGF5mZcS6sDzETdEkM6AdVYIwqjqPLzVkZvg4/w64y66Op
	 tnv0hHrsgLhg3ejYc/ULOmcCNHlzNHs0yvxlPzqLgrOPtJZziysUzZWquuKVpeaszmvWv
	 7Ti/oJHhxaPEWZwnHI/YYrmO3B0diXI/rpyN7cx6A8uEQAJ2x4eabrZ9duauaOaAnkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIfTEoZh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDEE606A685
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 08:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDEE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIfTEoZh
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b51871c5c4so2788167b3.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 00:47:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978857; cv=none;
        d=google.com; s=arc-20260327;
        b=bUvSGZbMYj+xrfiFKfP5RV9ZFXnouDO0TW6Y3yER1uwr12/EdcNOvaaH7O8NMzaqqc
         v2dBR6BJkPxy53W13m/znGvIJEQ7yOD05WdBFCZOCDPP8xvHjPYFGg7s+zQ2RyBYymR3
         dIOM5aFpW6HAepROGu6mR6CW5389fqjy3oj1g0W5bdErplYPzsWlSO4byHvUVji4Up/b
         xmOBFr5bPrRzBpoeTeDF0icamX1iEvWpJMxvHklw3Nxb7Px3BkyxgX26JAOm6a+xmFjM
         AH/XlpwhlJRnsrOdq6ihnb3fE1Qz659Od1tdh6ryXR4GpgIGlss3DDUIHz0NzyGWKgd/
         DsRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        fh=4DeNNgA5erMjGg2NXpDO4wfAvzQHtG9+F9O4QFbFOUE=;
        b=TGL0HEMnOPzLSn/iAkyc5VjoxWdMmkMClnpB0jdm1c60I+Ah+54pH8S3xuKck5RqBF
         isiU+4hxHynAa7Sx8he2e9EQFZeLO4zJWAhgvnL3Qhrzz/SZ0pX2hMcjAScfeHQ0lfFL
         kYTOr2nnI+vwaMbHGvyZr8EVIZn3Ki2xYrNyajaB5O0pFOYBuaPFYcRsDU9m9Z0PKcXi
         lVOy/O9RRcOFuUl9LCWqTycylkyWBcoLSWoFhc3UfVlHUlmAvdCmrptpE7tUKXCxe76B
         rMzE12gW+BUvBnAegWxQBYg1GsgrCGXyDlGmTxE1cTgmz/ZeaaYX3nzrQ4Ik7kFjfyui
         7Kpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978857; x=1797583657; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        b=JIfTEoZhkvU5O6y653BNVEaSWsUmyrrNaV4pL+c6u/sKBBYA7D+BeXS1mFxKjJyJa6
         LrT9DEDcZHdM3/My2d52exc6bDNBjG8afIFcJy17qBK06fNAfyc6RUhLbT/IEUcGgVBc
         Gr1KnUGBhUcApUGet7RliR9yYu/gXb4RlV/Tsss1EUfChfGlin2bEAh8ovsZpp9X0FrD
         0KW7skkW0YYNgT7ztTECaLexoSkc7fxWvmQ9BYdi/vNAwqc9rCnZTcgC84jB2jBwR1aS
         vLrMclKiwhMpdGAqgfSnoElxHVTqvsMHdO+ws4CG9kuv2J/2gemOhJA211V0/Z8Cc1fy
         /ZQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978857; x=1797583657;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        b=iBwQvNxNj4DMblxnGYUvoeI7a+GCyC6xv74bBjw5DJMCcSgdIhGps58QK/MPJZ9iz4
         pblKG495pXDXMpwHalL+W8BByRoHo1QPTOXhFLzl3FHhYD4ojctKN1SgeaRntwJx3O8+
         oK+CeI1VVwZYjrsOXRX62BHZPmGFvcd8khPBZLzj1MSZu/um6K2KNtroiKg43ZbPlE0D
         b8/Z6S7K2rF+Q//JVWILDSO+SKxg7c2uux8oTwI0Mw7ZKNK+gMgyhkL/FwHP+2+WP2Fc
         DIQXsFBUC9OA0X9aCrUn3hcWk0/XU91iNiptEf8poFyUqeNWQFsuVh08vfryXH6o21z5
         Yv/A==
X-Forwarded-Encrypted: i=1; AL+hErEmxfsoKFmIgfkCLF5/u9buRO8On2cNTbnEISWz/PE4HrOxC6SDyCiHk9t9qR9X44tuuzpSqrqnJFwoTQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9CJl2frkL013asYP5jj6otr+UKYKVJvrQM253cOVFx5SSacwyX
	1p0SS+QMUZW1SYnKumDKeidteTinMTuJjPRgq+l/4Z4Vuta5xdE8KVzMF+8ZtGsC7uvvf2b2RfH
	ob9mRfApMDiAyPwTQ6zb4Z5MUS4ut40T8sqU3
X-Gm-Gg: AZFdTZcKqHxZvbA0nL8jc9sMor4CGSe1hh+/UpxbVkbZlJektgCCIY64ZbXpeC27r+b
	/T6cG1ot0PZkLKUInAGYWUXPKWaRLWqFUdjTFu8zGkqjyNIg43rG6Rc/H6T5EEsbAy0WVkZDrAh
	m1TjXTx70RZnF0ia0F7mzOYwDtWOq2L+wo1Usb1aHH08VJxhONvyvAWKvfwIoFZdeaSNQjhi919
	9t1pPej0r2NbhgtPHQ9uMcs6aLxipUV8b/7hD2fy0LvGWBNX0ImpLRs4p+YSed0fmzKVvW57pP1
	sxZwTE+Ma5vYS5ySx1DrBx+t+Uor/YpDCCGSSqQEJwGcqBc+KonQM30wNlU3YAd7YXFBgeYcVTi
	POWNgpYpK0VLVhs3lMZLo+iaeEuZStnmqFQ==
X-Received: by 2002:a05:690e:1686:b0:67e:5e9:b390 with SMTP id
 956f58d0204a3-680551dcd9fmr545714d50.31.1796978857233; Fri, 11 Dec 2026
 00:47:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 00:47:36 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
References: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:47:36 -0800
X-Gm-Features: Aa3M54pYEC-zIWoI94gBtQ26PW79ztJT4FXqnV4UdgOwWrmXZT27xwI-06FpNLw
Message-ID: <CA+gYdc3pFtVdnJA3kh8RFGDhFGJENctx6eSjL_fZ3zknFgy4zQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Diogo Sousa <diogogsousa@gmail.com>
Cc: Vijendar Mukunda <vijendar.mukunda@amd.com>, Mario Limonciello <superm1@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, David Glushkov <david.glushkov@sntiq.com>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Diogo,

Thanks for the analysis.  It explains a data point I could not account for
before, and I can confirm it on the MECHREVO JIAOLONG.

I ran a controlled pair on the same boot, with the stock (unmodified)
driver bound in both cases, so acp6x_init() and acp6x_deinit() ran and
gated the shared clock on every suspend:

  pm_async=0, two s2idle cycles: no CORB errors
  pm_async=1, two s2idle cycles: "CORB reset timeout#2" on the first cycle

The only variable is whether ACP and HDA resume in parallel.  That rules
out the clock gating alone as the trigger and matches the _PS0 race you
describe.

This board's firmware has the same shape: SSDT24 contains
_SB.PCI0.GP17.AZAL and _SB.PCI0.GP17.ACP_, methods M276/M277/M278/M279
and M27A-M27E, plus the "Wait mmRSMU_PGFSM_STATUS_ACP status timeout"
strings that M276 executes before the flag check.

So I support the PCI quirk.  It covers the DMIC-list boards this series
cannot reach (HP OMEN 16-ap0xxx, MSI Raider A18 HX A9WJG), and the two
changes do not conflict.

The report about blacklisting causing hard power-offs matters for patch 4.
I will rework the series so it no longer claims to fix the CORB regression:
the rationale is only that a function with no consumer should not be
initialized, and the CORB fix belongs to the quirk.  If unbinding is
unsafe on some boards, patch 4 should be dropped rather than kept as a
workaround.

Thanks,
MuXian
