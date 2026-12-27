Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798407056;
	b=FqwlsSrjJTjSTyjGAQWCK43xchazEs8XXneGn1DRkENdpZvx9ovyEBSPMrU4hdlhxFi5
	 rSFHkCUbJk8IEP4eheJ+/hU0TJ0tC5fTODQcymFBWPdIICBYmTnIIw6Bh+JS9Koyc28h3
	 YFfUDAVTC/0xy1eQa6z/vexboFVs1tdw7hoIcDSbD8D+2i3FAXGjZXnMQahfWRqfkYniu
	 PAAUUR5dZiviCaTT5xdvIbjLnqaplmrZKNd/iOvRoLACwJ9k/JTEObaO06faL2LXPHb1x
	 mMpkILSU8VVxHrFBsBngsOj9C7yZmxjCV3meginV4RL50tTNiPnEF0/kM6IdHcqA10A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=t4aQEHmvMThC1amy/veWGL0yTI7cQNL7xvA3bK8yTRw=;
	b=2tn2H5XSMdLdEtEkHtbZSPsWWUz5+de6I1GpebgQaK9/Wmt6Mx6QlLoVQHlKhdXgTGLN
	 sFttmI9udpH7Pol17b7rvikdDtL0jfamcRVmt4jWGRvo9MGNJjvwsgY8Nm/j8H3fo6flT
	 +Zw1gy1/PQ6EXVS0D9UbUMsttYPmw7eg754lSBCClqD/dgALjq6YxxYvcsBab3Scqwpsm
	 Q8kumFKoDayPyjci/gK/7yRwTR1uAvxR2pzaxJUTpuAfdD9mX5NS3un6OR2/Un99DVuuS
	 mQQ6RVv+LWyXSHb6A8YnRpluhVNliKhSeoCjLOxTXvXdED6BgcZIbr/C9E7yr27VnTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbsh7xwy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D8B606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 21:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbsh7xwy
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so854462eec.1
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 13:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798407055; cv=none;
        d=google.com; s=arc-20260327;
        b=TUplkjNZbE0f+yKmTYpTd7bbQUixwcvrGW7qd1OrbUvbjz85U2P/aeYDyCRNroC8rn
         860gc9iu8r3sCpLMYcho1nLjPgbcJ4lIfWt6NE2mlS7kKO0umjLzpRz4VxagffRVbRG2
         c8BgupOAA7FrVtcT2bLmVrrsG2uBf5J479qBldafQ/99GYhkwWG6RhGsy9Z+OGNmU1MZ
         9LJQjftgLwC5rDgNCQwzoqNsAPoof0hMWQXkBu2NoZpZrYsfEwcsI0kq8kfLI58GVi/P
         c2URPLWn1pmrllZvc4lDW8CxB+OW0s9bZ8A2LdAdEoC2hKENw7UF2di0pGS4dzx8s8dV
         l9Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=t4aQEHmvMThC1amy/veWGL0yTI7cQNL7xvA3bK8yTRw=;
        fh=Hco2gNIQlH9KPxD4Du+fX5o4sLXuMZJ1jii8oc5RVA4=;
        b=LSoI6VT/atORyc45vhso4Vyl0Ftuo1uWxNsQteC+NLBR9Ag1wuF4G7SL6QSEWvlyUH
         Brm74y/kbUo51OVNVTCBgVcH/9vyI9pFfiJxW3v0Q7H0VEodnQ75UbG8KJyVIUPyLdH4
         JIXGQX984ANEOAquy88+rh3rURHto5FIXvrR8EgTmZpeRyVsSKuKFbwQD/1QBsJfNWOi
         ifMHcxBhXa86kmxJvNbdU17brdBzx2Jz7sWpP+G60pp2sSSnCzoLdt/9nGTL5MVP3mfJ
         txjCMCly8x22y3LR0iF6dmAx2cxzjpsPM6zfk/Cz8ajVgJ/JGqtJH+VVlH8bcEtD/sEf
         U6DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798407055; x=1799011855; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4aQEHmvMThC1amy/veWGL0yTI7cQNL7xvA3bK8yTRw=;
        b=sbsh7xwyLt/k63FtcKXf0GylReVmJ5YOZ82zsS9/uYn/MteWdFIOZc6paQyq3fasX7
         yTgtXUho/F+D/wINT0T9X75cokGDfmglRekVGMK78uK3XX23zsr6POHrM3JUYqURTWdU
         YHkK5EsFHmG76U2KqKOEcarG2k2cqlnFQ/mErtCNf39ipHOTxhovf+OebYTBMle+Q+b7
         ukUYZxTL/wqlJ9BeEO8GFlM8qU3QDFqNVu0ktgQGsItzO+Mh3FUJ2DedoKZZE/3TwkEd
         1S5jAbsnc2CrLOAlf8Pm6scDEvR+Gv+zX7vzMwqFZPBGdY97/EogQjdUhKEFQErFguLk
         1HSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407055; x=1799011855;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t4aQEHmvMThC1amy/veWGL0yTI7cQNL7xvA3bK8yTRw=;
        b=BfP1EowINCZlZ5OuuaRg0X7MLBcJp6GYpC37ksuAJ66ILBX/NFf37YGbAlZsxa4BsH
         ABTMPyW2Lnmn41lgwFxBBtqD7fXGbIpanoMbkM40rcuhhdId4HIxN1a1Y5XfEwIuNZr5
         jeLZUGKAM6oXB8CnCaT6FYvfJtheIBdvki4O9w3OPKOuACPAAZykKS32KdGyE3SJuAfX
         phmZc8q0owIRSz9atIigtmiaqujS4dHQRXrYIWh3jwHNjUWp038CXnoZ3irBLn/l+SmJ
         uiiPuxjkHHM5gMOO3YZbgg1dxpaolA4QXeJ/xL4Hc7Pa0D39zC39lGcx0pvbr4hnbnq1
         3jRA==
X-Gm-Message-State: AB4q+uFRSAofMhRo0QuVq5K5ME3CH/7D7QeMNzzh9e8F/UeKqVkjJl5V
	B1+DCjdKMomqKpo0olU8Ssy/pAZcDnN2pE0HTJPdURPYimPaws03F+fvL9xrJ4S1pKOlpql8ZIZ
	VHxCPNJMaKbirodSqi+LdbAw/s2F6+FnAijicNQI=
X-Gm-Gg: AZFdTZdPfPmBZQGVgS0+mhwVnhVGtGshWTooKE2oLkgUybRzNngQym2Y7FqgnfXLbcE
	MHTWpSqd6nhXLnE6dn93r9ShF7cGif7i/MzlTIj7YGXa52davxs9D9Rj9C/qf2543ancgQNV9lR
	QheWCKXABD8rZslCS0xStNnQqgNPz7Nq99UKLrOharLlPpOM+7eV4ZxJx5Brkmp7Ffgu9EO/j+I
	bg90V6MyHQ9dxYNYzTArFUjQtT31UBM0CjQ2kE9vEUaMlrePO9LIC4cqhJJOWAAxtPhb70Gav4A
	ZlyXi1fR1kLlbmwR8BugLFEajUvjDZAt79G/YHxVev6kNL3/GBeo6CKz/p3ZUpImQiBiBu16JDX
	NhXbyGGHcZzgDLeZT0mqZwDNvg8/6bZT4IplsMubdBg0Bje0GzEektaw=
X-Received: by 2002:a05:7300:6d23:b0:38d:4988:dcc3 with SMTP id
 5a478bee46e88-38d4988e50amr4724164eec.18.1798407055150; Sun, 27 Dec 2026
 13:30:55 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: William Croson <walrusbonzo@gmail.com>
Date: Sun, 27 Dec 2026 21:30:44 +0000
X-Gm-Features: Aa3M54oIfruTtH5CNEqKcCffLLaIyYo7PCwAqVT0dXWJFsvAl5iAQh4dr6PKF7g
Message-ID: <CAJkWkQfNa=TDZoOQioViCepnYZ7eeCTC=ihRByM7=k9k3r_vuQ@mail.gmail.com>
Subject: [Question] DCN 4.0.1: can the HDMI audio block send One Bit Audio
 (DSD) packets?
To: amd-gfx@lists.freedesktop.org
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

Can the HDMI audio hardware in DCN 4.0.1 (Radeon RX 9070 XT) send One Bit
Audio Sample Packets (HDMI packet type 0x07), as used for DSD/SACD audio?
Or is that not implemented in the hardware?

I'm interested in sending DSD unconverted from an open source audio player
on Linux to an HDMI receiver that accepts it.

From reading the 6.17 sources, it looks unsupported:

- drivers/gpu/drm/amd/display/dc/dce/dce_audio.c skips
  AUDIO_FORMAT_CODE_1BITAUDIO and AUDIO_FORMAT_CODE_DST when programming
  the audio descriptors ("those are unsupported, skip programming").

- sound/hda/codecs/hdmi/atihdmi.c skips AUDIO_CODING_TYPE_SACD and
  AUDIO_CODING_TYPE_DST when building the ELD ("not handled by ATI/AMD").

- I found no field for one bit audio in dcn_4_1_0_sh_mask.h. The closest
  I could see were STREAM_TYPE in the converter format, HBR_ENABLE and
  CODING_TYPE in the pin controls, and the AFMT_AUDIO_PACKET_CONTROL2
  overrides.

What I can't tell from the code is whether this is a hardware limit or
just something the driver has never needed. So:

1. Can the hardware generate packet type 0x07 at all, on DCN 4.0.1 or any
   other DCN version?

2. If it can't, is that true of all DCN generations so far?

If the hardware can do it, I'd be glad to help with testing.

A plain "no, the hardware can't do this" would be a useful answer too.

Thanks,
Will
