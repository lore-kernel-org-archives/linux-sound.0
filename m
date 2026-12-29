Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551891;
	b=eo0NUOvQNVDbjohB19MMKJwbIMpbJXb5h+ibQC9O9ClVo+/E0DDxlo7NkakeY5x/Q+zl
	 0EUtGOBFPX9Cwn8eFlqvtzZAWvbPsTEu9DxNE8LAM7roqlqn02V13+OTyVg+VJ+Z3nR05
	 rPP66+6nDOeZ4WwHAHEavqCjcgn3l03phAOt0d+ME8BJH6ghQv0yPJp9UHGeWF1YwGTD0
	 GlIUOCNQ7Wrn6JrZGewm4ls1IMHn/n+6zXJDAO71VXCpabbeQhEWOCjWmOpJqoHQRA4hK
	 +TmykQLt7jgVPPoz7Bk3mfltG4SuQ5qOn2qb3QIiw8FtrmTFE6LsKDfcN9C0vfRUS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:In-Reply-To:References:Subject:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=PhT63l6Ip3Mn/wgeW+Y52kgiOrQSgNQEiV1/vEC/lF8=;
	b=WGC5YIsuLRhJXp+CUNBcGJ6iKyGEtuI3IZP/da/Tia/d5aZG8+p59noHNs/qoMtlSVA7
	 Dp/fS7ivw+YS0Si93fGuNP6MiWYkDnf0bezKabcQIxXfBTEDYtUeQEah+I7lVsFQEOOfm
	 w5ED5czP2/G0xj0LbG1xzXJFKFdxd4oHwZno4JZRnqYsIFUDYbBZ3ph2Mf2rYArK4VdMq
	 +2pZE2rw2f6OhxJGhjVrEhNNL2stybTI1Ws9oePL3H6bf8mNQyaevpKXolagmHhf4qoYR
	 BDV7mEIQ1HkO9aSFCN7q7tb530wo+MzQ6foQne22Tv1U4hm7OvPXWIrU76ulWuoVUFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Dzq3DF;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE82606A683
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 13:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE82606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Dzq3DF
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so10356503eec.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551890; x=1799156690; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PhT63l6Ip3Mn/wgeW+Y52kgiOrQSgNQEiV1/vEC/lF8=;
        b=z6Dzq3DFONruc9GCNp7YqljkmNYIrV9cA/a36J7TgVbC4c5Zz8SjpXXvj05/Ll1exD
         oDNdIYhRlyIS6B+RktM2g/HiKmaS9K4flZGdwAiDgNOsa3Fs5dqMz0fnDn5cF6NCmXt5
         bRRPjsgJQ64UrUQfUTNjK9bFGnDS9MlaQIvI3YAp1kteaIaqbfbf1Qjpw2OC2WCB6J3L
         jpdRdlYtFC+lzA0rqm+2qX+riOzz4/WqqA1AsDW9TXrhKEVY6+EmdtlZVuph1eHz+W+b
         QC5taQpV6j2SYjdE4TokJC+qEyfKaGhChdl7WVOQUFje/xDvS86SQsgFp8UOiMiF5sLK
         TRLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551890; x=1799156690;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PhT63l6Ip3Mn/wgeW+Y52kgiOrQSgNQEiV1/vEC/lF8=;
        b=j5Ml5zMm+q1a9vmKzvmrebGB66ig6fDQ2aV2+Gf1WywibZ5T29c2K5dM6iSLxeDsVs
         DVHw84oUVcHXm0YlYRZYd/sdlJxTTk6Ue6oE+uMmMlyg7g2P+PZRhcZPHadf3mB7bvzK
         uQOysjs8BlJ8WlrfjI8z9sDh1C2glHM/Hl10bCK0WUEB/QkhezxCm5zGJa0T0+I1kdTv
         Ich4OGrmPQdvNkxNLj8/YyPAa3MsLqbJL5RRjOr9YXZzIrbH1USdgXzTyUM2TMt3BLWu
         mQAABDWZkmbMBiLEUFojuJRl7vC0G9FPwTWpFc+jfjjEJXzUwqeesW00uSskrwoD406/
         t5Ag==
X-Forwarded-Encrypted: i=1; AL+hErGNvIy4KDTCHce8ooZKMePhGzuITVYU0Pg/5TXm/vD+FC+k0BzQwGGrp+Zbk6EKiRT/TTUbF2bmQirF+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEt2evjgzl1pa9tTCu89pOaN6W7YEjjNsRXn2gAwpRl0zJa1wXS
	olMc5BUv4UMWUFBQzrJEc1PdLUcPLOKHo48I7X+9C70DNPfL8GTIurnUlpqoAZyzAow=
X-Gm-Gg: AZFdTZfCg4SOTYydi3sHZBo9s9stzVQX37YGDAMwSZhaaeCbdQ8S7N5oYHs8JcPd1HU
	MXzaJPwtsMXQql21MpOBvKqjhLXmRMOZAZAX3dyNq78MEWXcPTgFcFOgtxXq+g4oi8k87zmthxQ
	qvgJu8ysLyXTCaxFkR6+93ZVfNUhaj7j913xN6nIAMu/pSOjdNsyFk7Mt3aLBNaP1bT/4TynY2R
	ysnKjtMLN4Ew20Zgy2yLoDD28m/EWb5I4xyVv5dJK/Axg4+bfmKBw1aunE1KkUFQnrJF8Gq/MP8
	jMZqAYaC2+vpGr3Y01sFx/YynswW2GQ0ukEN+uiWTQ3StUOi4w9sImjV3oIwW3nTDmPaDu4qTx/
	CUJ8oaAvRo+ZVnIPjyjDBoa5xTHTIsaEtcUzhmEDbOsTXMTsPZwaqWvKIk4PdgfkY2BGcwguGTz
	Jl6jLqV5tcZBaXDDjBMQ52qqaXFe4T6oWxf1gpqhDHrPuq0cLXJ6iygDWVRufTUPdAlFyLGjsVE
	b81HevIA2wf9HpB8qPIBiYkOZ6Wa+ER5VqeWHAyZrT30MTBrn2zTrqNsDmxjskrk/YVipuoAZhZ
	nS3ia4sn7ViN9xxZdafZ2d8B12h8qqxGNfBMACphmIxLkYXYXph1a8fivZExPI57gBcBsOl5fYr
	aA8BSqELZX6xCGvbJpShs6tJnab5P6HKCND3dOFZOnhZXyJTNHUyawndSyqWX7bviKi6DaxHi
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr35936485eec.16.1798551890084;
        Tue, 29 Dec 2026 05:44:50 -0800 (PST)
Received: from ?IPv6:2800:a4:aa8:3400:9161:ad42:6c3a:f925? ([2800:a4:aa8:3400:9161:ad42:6c3a:f925])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm75749666eec.3.2026.12.29.05.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:44:49 -0800 (PST)
Date: Tue, 29 Dec 2026 10:44:45 -0300
From: David Diaz Fernandez <davidiazfz@gmail.com>
To: Kailang <kailang@realtek.com>
Cc: "=?utf-8?Q?tiwai=40suse.com?=" <tiwai@suse.com>, 
 "=?utf-8?Q?perex=40perex.cz?=" <perex@perex.cz>, 
 "=?utf-8?Q?linux-sound=40vger.kernel.org?="
 <linux-sound@vger.kernel.org>, 
 "=?utf-8?Q?linux-kernel=40vger.kernel.org?="
 <linux-kernel@vger.kernel.org>
Message-ID: <81C3D3F6-6EC5-4D2C-A606-01571E4A7C64@getmailspring.com>
In-Reply-To: <a75e47b8011a431099707a5f09f37a5a@realtek.com>
References: <a75e47b8011a431099707a5f09f37a5a@realtek.com>
Subject: Re: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion
 x360 14m-dh1xxx (ALC295, codec SSID 103c:866e)
X-Mailer: Mailspring
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Kailang,

Thank you. 0x0d = 0xa023 works on this machine.

I tested it with COEF 0x07 left at its original value (0x0200):

  COEF 0x0d   Speakers
  0xa02f      silent     (original value)
  0xa023      work

The speakers also work after reloading snd_hda_intel with your verb in
the patch file. The headphones work and are clean, with no whine.

I can test a kernel patch for codec SSID 103c:866e.

Thanks,
David

On Dec 29 2026, at 4:02 am, Kailang <kailang@realtek.com> wrote:

> Hi David,
> 
> Could you test again with below verb?
> 
> [verb]
>  0x20 0x500 0x0d
>  0x20 0x400 0xa023
> 
> 0x0d : 0x3000  this value was wrong.
> 
> BR,
> Kailang
