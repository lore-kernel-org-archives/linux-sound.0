Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114118;
	b=qFYmiqumqA/gzdFhidOJ7E5O1nzborIW3atuv3WIKRXIAmdjNAJUQoNQbiRfJqngKwNX
	 +qMxILGxo9SbKLjuU0IiFP/Ubz5+JSlC4Px7KTf4KaJj7o270+xlwNc46V5k1LdvPaIo2
	 nlt15sC/jRrBQYcIX6wgKAzsn1bG3KXvHelMiM+aHV0h1DMfSGTVTcPYcOk+o3PsmlYAr
	 LyQ6huSht5EaHL6vyMySQc/D4K13vtZelyFPP87VRKBCsAm3VVx5ZW/ugTEsxMGrY8rEb
	 VSAMmuOAgrkrsDCAF9kA7ZtQnaOF5nXA0dZCT4jBm+qMyXWEXligqLTQ6l5uW54jvPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
	b=ZVx3g3MgBOzkZ/xWifzydfYLhPQYEoV9gN12tW4opqa5k+zHN/ul6wPKjJMwWl7sUXE3
	 yzNi/MEPhsEfKvrWVhsvVvO5Aj65sBZrgtjwLkB65+8pei4AqzDeaaAd65uB+UV4ew3Rc
	 8TprXH62FxicfQ5RkXZYaKjj0Cnl+lpUT4COsYhOT7stESkK1D5LB1m4fezzVBFmkcp/T
	 n23/RLKOpywX8wm78sIy1h6s8XaYebjlLCzyE8BIBTKRFPgmzijQZLXCAr43Bc5ZInMkZ
	 llhvx0GOP2HLvkRmDQXRhia9SmUkmWOlFR7glkNuLNpmN7KXjSnL7d5FMd12jWbU45g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlfoA5vh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49119606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 08:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49119606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlfoA5vh
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so484206a91.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 00:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114117; cv=none;
        d=google.com; s=arc-20260327;
        b=MSXLLBIGbALe2nHzwqAqM7qCuRkCl/+ZlUXWLyMKdNSLBqmQGJtZebMuTmTPv7EJjZ
         5EVwqMRR2sY69scUiyHa2jtq8+f3pcxnaiO+TtkVPMEaXyXudTUcK2VKHpkXCv1QvYmT
         C8PMB5o4Lf9IZj8JY1GpNt7eSneLBa5aS/bnVFcyYHH6uVtuuXenu330mWyY7byUn7gz
         SOvhocNVIAqwQyDDCnyY1IV8KrH+nhrhpadsJKLcWldLXVwePmmMeJ7SH21AEqWhljgn
         n1ieXSX5VHxOgF2kRGjgKpiOS9ANjXpqGEY73DWt8fcQgHjCn0uJ84/BA5rHYkqnXaxU
         932w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        fh=SAPYxOhl4AL7oRG5ufomn53G/GiyoPaupEswa5wsvBY=;
        b=R+BkSIhVZ/hubPZdfN/hGJgRxH1CiQdkhCTD/wAt8x1V0YYQ+XX7eZy+2Uwp8tCx2l
         rSVaPMtlw/bb7Puv46QC4gqhmGyu1niUnWuA8DUfOc4DJ3O0AmoeCYShDRBn7uvQGyBC
         geIUpMU43miinTTcmLSoAzuphs/ewgiAznXck74kswXfttcemHLVfUQhvSYtDQgeDR+1
         M1myzFgctQPbB4KWNKLCHaYk5zFpDoJSYkxyBLMXBClpMxrAeT2cV5u7Xg6LXzsjy84t
         Wyq1pJtf526Co+4xqOWUFxCtJ0wE8BNDIQEiL9yYfz6GWMqMbJDCv4S5tsbhKgf42zKC
         6vBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114117; x=1796718917; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        b=GlfoA5vhXIeilPNJecFn/sZJrmHRmzpVmU7dB3Dp0kqH7D1MnbrWihfWsmIUUvFxYh
         baMOr+2LxYpKXOCPUTXiVjUFEC5IzNQQYW6Nec4ijUwme7Q5vGnC8+rcYGwC6a97vCJd
         NGuC5fm6aiCh8XcTA6kivh4VGvEhlfUIGhMc7GCUMSDBYWjKgaXXaEucfC1nz8tRxob2
         nt2EvBIQqCEHfwGGvRBwKp/Vf/vSBtjPUhNyeWYQwt73Q8YBxNysFP10e0v5mGh91CBI
         150wWawCsaaUT9bK1FdZsFfZXKE4J4lnOBiuOwO6dWxDuNATAR/6J5i4I2THjz9bLufx
         9F9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114117; x=1796718917;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        b=oxNzXU4LChPs/Aop0uhMHHtboh7dD6ZmCn6hAjQcVfk5U9YhsQGHC2EotnKeNb7QLn
         BzhtNc7VQzuPVj7/Ogemcr37UV1jH3WNjHZynuHXI6b+1Dq87RWwEYYoQpwDkak8Xrmy
         wl5C+wsX8Yc/SZFD2xaWgTHz469LPAr0ajaXGyxgN0TGuKEqM8BrD6eI5X2g1ukokkms
         vSLimsqFvEJrv3OWz87GddrajySttxnhep6PQDKucFicccGnjYUjRceaDz58SIT/QH6w
         fEHXaxCMaGG17LEQ2oxo9p2hsiPpbXkxB7T9cS8yWFt9BqvfELDa0OAp5S+pgWPkKDcJ
         XOmw==
X-Forwarded-Encrypted: i=1; AL+hErEzXFJIybidAzYQr1KB+8qTctq7UGqXKU6YQgCApkheZjwyOuXW+5alOAFIUxW1D9M/RB9qAwer1FvM3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/CBLAIWqM/N/INEfMRQ/BTt/QVN0TT3srFkhFPaar/0kbLxVaA
	7+KExCj7i95bvT2cOMhvfLN6wWIjB+HFuSQvwV7qxKucTuCMdh44iznF9KpX6BPtD9FMhtbAjtw
	0E2YGqSSTuniNHbEdiP0x7uGaaf16nZU=
X-Gm-Gg: AZFdTZfyWRPrnO6/bf4smpubRdR4s+z5pm58Tpn4fiwkgKQxm6byS+laZhf8QYKJtag
	WBPbPrmkCHxhkXU5kIE3iLpH3jLH5s9bhmCK+Pqdm0M9ghpvPg7xq1VRNRtoQr+ZqiU0qrAy5sV
	P+avb3F3jYCTbtikhumTLrhoJQ/1BKDv2XWr8uM7NxkNTFx097YajWjfqRtLNt/hxjIRdVHg6Jj
	Gocnbw4vZNPPkG8A3H8NFVX7v6ygcLPab/FNvDhJrl7zqvwlsCk+4kr+mG2GNha5Q3jcqiZUOlP
	khEgbrR+Hnt4REP6b0N/fPacnVFwfp+i3D7gPgZMNFVUKZt8yd7UaWKG4xwvGGBDWpEL5JBvwBy
	vNT3TTeCrR2L/UODYyebswOdIjUYqwf3f5Da5xq3gOfJUCDhEsKkMrAzXGFU6jt7f0gy7Iu3DXH
	B0CTGyCbvGWwBiDybTY6FQR5RNoEUUKtc6C/O5ZcCn/DlENEwn
X-Received: by 2002:a17:90b:3d4d:b0:3b1:6689:a016 with SMTP id
 98e67ed59e1d1-3b41c9082famr24755405a91.16.1796114117292; Tue, 01 Dec 2026
 00:35:17 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092345.12383-1-phucduc.bui@gmail.com> <20261127092345.12383-3-phucduc.bui@gmail.com>
 <e8344834-5cfd-453e-af28-5a2bc385e582@foss.st.com>
In-Reply-To: <e8344834-5cfd-453e-af28-5a2bc385e582@foss.st.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 15:35:06 +0700
X-Gm-Features: Aa3M54rRw3lefNKK2qVqy3uyEWU0svllYQ1VLEPHM5F8UYLmckO3QDcfH0a1T9Q
Message-ID: <CAABR9nH+LrxbRPCRoj5J47-g8maJUKHMiUueEJszjwbdyccfMg@mail.gmail.com>
Subject: Re: [PATCH 2/3] ASoC: stm32: spdifrx: Fix refcount on sync failure
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	linux-sound@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

Thanks for the review, you're right about the trigger path.

>
> I realize that cleanup path needs to be at least re-ordered.
> I will think about another patch to fix this.
>

I'll drop this patch and leave the refcount/cleanup rework to you.
The other two patches will be resent as v2.

Best regards,
Phuc
