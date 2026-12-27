Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798356812;
	b=VMC8Gj/nE8vYS38zaUXOOZcp9yVGva7xomsRQIUUZhqb6SjK98rOG2M7rvQlklGifTTW
	 WfW11nwybeIBCOKrznMbTBVdaOjMCVMcyfusRg5dd5y2KGQ6pn5l3v2EIChSbrHZbskBp
	 5oHl8LHWJ2BIanJPTmXxXMi/J/Nmh0aPNEd149uv1TE/HF1+oj9knfnDzNH3p5Wr18lrW
	 VUAf2dQi8BG1RI+No8v4bBzhINyX4ySRpebcYRG6e4ZHUrSkuhxHa/fpvo+Ls/10SmZe0
	 A3N0IPp19yX+9a9zZ0/t+2+kc8BfW+QLMMK3ZY68gEVxUPS5TqskXzg4IDTsaX5Vt3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XF1N+mh2sBf2obefhBFCAsMVVzBvIXiSxOrd/3M27DM=;
	b=WrNLh7vFJz/Xqw0+xOdYq4XhhOlAlBrnvm4IaL+wP12ShU9R1qWgAzz9jtpEH35XstM7
	 gxavcLM/BpTNytgZgC7G9YcdSbwCcPfJMf0gGmrsWioHtCO87+xl9lcJCrl2CcmE2W/cX
	 mfnmgb+vDuNn9Pb/RUXBwVV35f6j4PsysZZollJB0Gc0ukTaERLw1xqK2U7JTVqW8EJfv
	 PGMwgfOCt59fckd0HcDXsY6ddpjUnbBDuEqoTxJmcuehaG/6+bcajkM3dfqgyCmtUlBlG
	 sso6+xvj4QZbDaQ3kiqOsAZ27NO0L5t1ptPDBQq2par5DbH4NGTkri/PGQlOaEvCZxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JwCZB+30;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEED606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 07:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JwCZB+30
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f720af013eso27836935ad.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 23:33:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798356811; cv=none;
        d=google.com; s=arc-20260327;
        b=QjHj5WVwnH78EhVzM/LbZAi77CpC15jnxgn5uvH23ftfv6K/Q7UJGOvrZ8BFMLddYK
         nvVmj0Z2uHBhmOMSgKanYgsXmEKTVAq9+bCE5jTn+sfZ8/YEeantdCpNTGD19lKHM9cS
         6QfNFsiP+mEQk+RV+WrMe2AsPdDaeqExUGYpDvFaiDzR+wRL9h9eye/KW3l3ec5mYIWF
         DTD3px8WsKS2K727P1GlhXm1nM+Q0zH9bd3Ua1R71M1WU+mcFT1sLOvVEnSnIBn9tP7U
         nVH4r2PPIYkV2k4qCthEw7GcF2kvbpx+aD7fTNrbCDj0nMjc1D4FEtSUbkDxFmJ8mg6c
         4B2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XF1N+mh2sBf2obefhBFCAsMVVzBvIXiSxOrd/3M27DM=;
        fh=qlblVDdmjp/NcK4i8JmJBUbNu72SbZtB7IQgCg3HOPw=;
        b=q/8VuF78xWa6GzZ9glKyrcH1lcw4jTO/sLAQNZPacKinVikd6BI9Pv8dNrwwSAGH1h
         iYIJaaqqXNARMess82uXZqK9o1Q3fdrsZsJ1LImnpUki9EFInqBNGhskUYd8A9TM0SiL
         wY24cFbEb1nvp4ylFjz9eqnbo8eslwJ4NHAMVWkvw7TrPQcnNvWKq02ZuuGOW7obhEnm
         G+nu9CiWPGQ6aorxOJ02EQNJa95BTBz30QgXa6KHtcACcWryuUWf97QOe770mMvFukqg
         njsKqy8ut7DX0VDgqywPNDvPdAiCA06e1NVdIQqTwfxJB7BVFafzBdeSutITsm/GzpNO
         1eSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356811; x=1798961611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XF1N+mh2sBf2obefhBFCAsMVVzBvIXiSxOrd/3M27DM=;
        b=JwCZB+30TvjSJiuzXEWbMv23f+n/SsQ0ZpM3c62Y5xCuIgZfr36OCu+lT+uytmNbKM
         HYdD9+vWy9qQ1jkxilXkpQpJSqZ3pIQ1E4b+6YeedrABKXLOMjWWpbWO1qt4iV/225ZH
         kuEt8ies2N28/m7Y7C14U8CxrumoxpUnPsB5XOaKWFnHO6pRCWcAs8LxvacmMWFyC9zN
         yVYKp2JG18aqlAARdWDet7uinjggsZNhUJBVv48zTHg8jLkAdPotAHgDBKL8wurdvY6Z
         G011l1G+RI3nLWo1JB/BPi7R2a3yLcozCdlzeX/DkjUsmZcYKSu8qTIwIhzT4XuwaUEw
         M/gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356811; x=1798961611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XF1N+mh2sBf2obefhBFCAsMVVzBvIXiSxOrd/3M27DM=;
        b=crePXm7Jw/VrzJl2KvKZsfZxdteVR/sKz0bCnalnOqwmfARGRimnKD3OzMGjGoXRLm
         65Fyg5p55fcnUUU38LCXVt8wzdaD7YDsElJEA031D0grxHgL5d7YkvrwUlhlFdAvrwnD
         VlUqsD+aMOKwC+Xgn4TjD7jWDM/Jw7o6PqcCxSGghU0ZqQlcS1wlUkb7I5Kd/Gy+HeC6
         940aHk9nrB375wtQ0rX8y0/obRgsyFd58EVfLDWg+9501LcIK9Ycj8ooMNEg7E74RHdn
         f8exMM+3JPIWHiO0VGWZR8naPDgsie9ACCNJm06qT2iLl6mSVULf5lvMlaBSo49Qulp1
         mJDw==
X-Gm-Message-State: AB4q+uELZWzOB6DzymQHHYS6YJYnVQTVy3THuEirqsh2nOnA33E/NAmX
	4rAMdu0Wks6gzQ7lLQau6TceYLLOvY1tlaWtt34VisniUgTt+4+wuFhJIUj9SkBh29Fib46dGBc
	hI6DPgA1Eh7BcspRTrqILVypojilGqWlaIpeTIQo=
X-Gm-Gg: AZFdTZcO9fNHrxqeD1zEXtjWPQogM7eXujXYzLEa5+V50n5e1BBK/dA51gTFW+D7CnM
	7yv/UBlpVjAvHpu40GRfwtCdkt4kcWeagXidT++pXrjpLTShRQeaU6RXWx2B97MV+hu5vRx/pWG
	JDzUAC11Ki/rJBSV74yYVs1KHzd5Xa/EtNtIjWVy2ig7sAXw4dlEBONKi5RXZNzxA6mlz8kc/tW
	K3URkVsOkDlS10cvj7V7hkF69DFrz0jxsUaBorTo4CMb6pUHwlVkftc26LsZ+WfqFlMA8gqh//B
	uDryddVfG1iOb3982FafgctxNNTMpfk0ZYWL5P4lDUX4R/aJmBmUTPrYAezG46XUrtY6pwUQ7b3
	v0CbPW6IOBw3FUL7wL0ghl8z3Xk7pvTRNURRG61QtHPDdmJHi16g7+JmRkt8iI80ULr07iAlC0O
	9jP2/m
X-Received: by 2002:a17:902:ec81:b0:2e8:c331:fc30 with SMTP id
 d9443c01a7336-2f77226ec88mr127441575ad.69.1798356811156; Sat, 26 Dec 2026
 23:33:31 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOpBUqjpyRfofyg6o6=EG1xCx+EnWQY+JRsYXPEJ21NtLwCi9A@mail.gmail.com>
 <c8d4292118074482a12022720c309c6b@realtek.com>
In-Reply-To: <c8d4292118074482a12022720c309c6b@realtek.com>
From: Ibrahim Vatansever <ibrahimvatansever@gmail.com>
Date: Sun, 27 Dec 2026 10:33:18 +0300
X-Gm-Features: Aa3M54r3fvVigJDHzq4VH_QNQsAw9P1ms_uN7t6_UUsYSLoiXs6hRSbHHMnsL8M
Message-ID: <CAOpBUqh2UoS9Mr4rfqz-P=BqABKq1+BDbO61gsFz+_3eis2pUg@mail.gmail.com>
Subject: Re: ALSA: hda/realtek: no speaker output on HP Pavilion Power
 15-cb0xx (ALC295, 103c:836b)
To: Kailang <kailang@realtek.com>
Cc: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Takashi Iwai <tiwai@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kailang,

Thank you for the reply. You are right. I tested it without the model:
the speaker works with only the two COEF writes, without alc295-hp-x360.

Patch file used (no [model] section):

  [codec]
  0x10ec0295 0x103c836b 0
  [verb]
  0x20 0x500 0x07
  0x20 0x400 0x7770
  0x20 0x500 0x0d
  0x20 0x400 0x3000

Kernel log with this file:

  ALC295: picked fixup  for PCI SSID 103c:0000
  autoconfig for ALC295: line_outs=3D1 (0x14/0x0/0x0/0x0/0x0) type:speaker
  hp_outs=3D1 (0x21/0x0/0x0/0x0/0x0)

BIOS pin configs (only 0x14 is a speaker, as you said):

  0x12 0xb7a60130
  0x13 0x40000000
  0x14 0x90170110
  0x16 0x411111f0
  0x17 0x411111f0
  0x18 0x411111f0
  0x19 0x03a11040
  0x1a 0x411111f0
  0x1b 0x411111f0
  0x1d 0x40600001
  0x1e 0x411111f0
  0x21 0x03211020

Without the COEF writes the speaker is silent. Are these the correct
COEF values for the class-D amp on this unit? I am happy to test a patch.

Thanks,
Ibrahim

Kailang <kailang@realtek.com>, 22 Ara 2026 Sal, 10:07 tarihinde =C5=9Funu y=
azd=C4=B1:
>
> Hi,
>
> This unit didn't use alc295-hp-x360 model. Because this unit don't have i=
2S speaker.
> This unit only supported internal class-D speaker.
>
> -----Original Message-----
> From: Ibrahim Vatansever <ibrahimvatansever@gmail.com>
> Sent: Sunday, December 20, 2026 2:29 PM
> To: linux-sound@vger.kernel.org
> Cc: Takashi Iwai <tiwai@suse.com>; Kailang <kailang@realtek.com>
> Subject: ALSA: hda/realtek: no speaker output on HP Pavilion Power 15-cb0=
xx (ALC295, 103c:836b)
>
>
> External mail : This email originated from outside the organization. Do n=
ot reply, click links, or open attachments unless you recognize the sender =
and know the content is safe.
>
>
>
> Hello,
>
> The internal speakers on the HP Pavilion Power Laptop 15-cb0xx produce no=
 sound under Linux. The stream plays normally (PCM is RUNNING and the mixer=
 works), but nothing comes out of the speakers. They work under Windows wit=
h the HP/Realtek driver.
>
> Hardware:
>   System:     HP Pavilion Power Laptop 15-cb0xx (SKU 2CR74EA#AB8, board 8=
36B)
>   BIOS:       Insyde F.42 (08/16/2021)
>   Controller: Intel CM238 HD Audio [8086:a171], subsystem [103c:836b]
>   Codec:      Realtek ALC295, vendor_id 0x10ec0295,
>               subsystem_id 0x103c836b, revision_id 0x100002
>   Kernel:     7.0.0-44-generic (Ubuntu 24.04 HWE)
>
> The quirk table has no entry for 103c:836b, so only the generic HP vendor=
 fallback is applied:
>
>   snd_hda_codec_alc269 hdaudioC1D0: ALC295: picked fixup  for PCI SSID 10=
3c:0000
>
> Workaround that restores the speakers (tested, persistent across reboots =
and S3 suspend/resume), loaded with "options snd-hda-intel patch=3D...":
>
>   [codec]
>   0x10ec0295 0x103c836b 0
>   [model]
>   alc295-hp-x360
>   [verb]
>   0x20 0x500 0x07
>   0x20 0x400 0x7770
>   0x20 0x500 0x0d
>   0x20 0x400 0x3000
>
> That is, ALC295_FIXUP_HP_X360 plus the processing coefficients COEF 0x07 =
=3D 0x7770 and COEF 0x0d =3D 0x3000 on node 0x20. Applying the "alc295-hp-x=
360" model alone was not enough; the speakers only started working once the=
 two COEF writes were added (tested at runtime with hda-verb, then confirme=
d via the patch file). The COEF values look like an external speaker amplif=
ier enable.
>
> With the workaround the codec is configured as:
>   line_outs=3D2 (0x17/0x14) type:speaker, hp_outs=3D1 (0x21),
>   Internal Mic=3D0x12
>
> Could a quirk entry for SND_PCI_QUIRK(0x103c, 0x836b, ...) be added that =
applies this? I am happy to test a patch and can provide alsa-info output.
>
> Thanks,
> Ibrahim Vatansever
