Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062149;
	b=Rn3hWyJf3M3l6PtuyUHYOJ3sLGho65/yIaZoWF7m0mVaJOAL6Io7Sv+mWj1TvKMNxlj6
	 nXHO4iXtu82cy9owFbcpzY1YNuCKgOlcv9fFqPQhSD9BHzboMrCs7k8ODps4Y8mE7i5oT
	 zx8P4fh/YCm0K+jI7Ubx1bjNmj6/+rk9IsxvKoYeAO8jH4PJpdRMgQtXUXex5iC/oHbsG
	 TmIA7775vZ38zYkl0aMgizEvZ98k1sYzK91d3VEgMjOF9BsD6zCLPTGP7B555E4udkyh0
	 h7qXlJnNR7zt2YlZEsHiG2x0Gc1BicxdTFdReqPyAAtY3/FI7CLAUrdMwiciNV3ABDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hbsKOpaRnTWCu7wKhhyxQKDsf/76iuDr9xPZtJy+xPI=;
	b=Mee7cxE81gEBuGRWD3vBzuDvq+R5rq/e8Qph3xDRvytiPCbbD2M7jW9pZn/8vzhakryn
	 MmHH6h1KCu0dJN94yhc+TaOu8+RkckolYvpRYYmymr2OKlzmYO9YByo3FY4kS9oHgy2/V
	 i6gICvcoXZufU0hxx8Vdvxio8aU3ELLWxZgoeg2aTGgMJxWjz8X0LpUANlUazVMlGFEMS
	 x6apNPOvPBpmDeQ8pxiPZ1TM/X3lCQD//ozdIXrVDKTVhRKsSGbyFXb57JAtlLKI7zsDr
	 J+jdLCwZNh6OpCnI6gitdb6JpjIcFKVB6NmxYj51K8BHRWGCI4+9/WkKRtQEFCQosxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNLbQNOH;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6962606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 18:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6962606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNLbQNOH
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-490d838b425so4569309fac.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062148; x=1796666948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbsKOpaRnTWCu7wKhhyxQKDsf/76iuDr9xPZtJy+xPI=;
        b=dNLbQNOHiy40QNeHlp/joMU0ZARID5m9w3BhBi9ZRNbdCdnZrlxYfcuNBGH8RzsPsl
         OANnd9U7puyk/k5vCesqPzioH6kQ7Semuk8D/L+HVnkVPBlMNesHTB6zPKQHIageu6qG
         9C5DpQmLStGkOWrFLhg11EbaC1hqAz/pBCkBTddudCmLUywOiMNOP17e5pUwXCSikcrc
         8LLM7wyAx5dubbSA+dy7i39XweNx81yyCCfFFB4sGxtruebCtSzmwKFvivH7IeJMinOK
         3BE21QapCMtsXT4AP1BEN6FY9vYdc6DLOrZIt8VPi8ZnW7Q3tTnV30yiVFL9F6X5ABjR
         bfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062148; x=1796666948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbsKOpaRnTWCu7wKhhyxQKDsf/76iuDr9xPZtJy+xPI=;
        b=2pwaeiNR1fzPMeA0Xj/I1omlxcso+h7KJIDbovNyDl1yaMNGuD339Nbnpr4x3SDBty
         C5BWyG/jpXP/ww8i47TCptW8RcruHGVwOw0obzj0rfGyxGxgcsJ8ENXUAsVaSPec+fyw
         1CYoZL9/euqNRbbFMQVrFTP6Czdqh3xr6F+EDhGv3x62WTTFceTg4Sgtiz7YW3wsSWx3
         7nszbR8Fzyg+Yw+IAS5d1pWByrK33c59swysvagwaZ4jGxKQIJMPsXmbfLrO1yw83tjA
         0ODv1IlIzagE6wEV/3z1N9Ccbn38H9ekdaOOOfJhMOgR92fJBUFMuz4kS5cHtUUBl9zm
         6AcA==
X-Forwarded-Encrypted: i=1; AL+hErEU7ZLWzAk7Miqzae2ZtHG2QkH6u+s8QoWOEiEoT8kRiP1WgIWVT/ai3Ul5VsB4ZAECJQabA6MXQJkT4w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/y2SZLEJR67yl5otzkX7d/BoThca9qrMFRp+CUCVlmmrexln7Z
	le4mqkEJNjTUBBex7Yt2iJLnt9+xU8Ez0IYsMd4pjY5eiQPggPkMqi/V
X-Gm-Gg: AZFdTZeGWhhrlomiV2QXADDtgrKZ60phigO7pAQCbzIp+HuhI/rbLmYHDramltoYXvp
	rjn/Ows7R5GnlqhYH7Rtl/3wo/nbfrOBkrUDVetQ64sy+HiXtvMKQKSRRqy/+pdfYsPRvUG1Ro6
	LTsUVwx39Fjy1/MW5xx9431kF7Qtk719xmZwu0oFjLdXuB8kDnTSP6V3fFHNxpj2mYkFYldfUxM
	vdvyFdDESE7xNXGNscmju1jYqeKfbNiZ+9Ol5fvw3VNlu9bxkT+RhHh9JZqp2ww91aRWqrLGRm6
	so3PjtLSU64GIo0BE39r39rKrGx3pfc7rlHa59E4B9JLpsY1V1rnuzDzTTa+n1n0abhZJz676O7
	hvYnzyWLZuVRFEreCDSnO/dUlUpqC+xu1WvFRX3dSvzK6TFOBZwQqdaEAhC8ZnZK+Ot6v4Zy8tf
	z/ueiMPNqdvsED3AkecBsecqns6gZOLB8XXPmAiRYNSuQhi0miD/6gyinnN4okmyq0gW/hJqx1t
	8/xsCh90Gizkcz2mthfgNoANcYCa1xNl+gtNrY8MnSBBoPiKY6x2QtXPBorM7bchv+ugoYn8oiO
	thzdjGU2tzPETbbdCcsmqz/Bb5BfOvQ=
X-Received: by 2002:a05:6871:cc:b0:47b:7862:c1c6 with SMTP id 586e51a60fabf-4bc80ec76a6mr30345472fac.23.1796062147584;
        Mon, 30 Nov 2026 10:09:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdbb4fsm27841569fac.5.2026.11.30.10.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:09:07 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v2 00/21] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Mon, 30 Nov 2026 12:08:28 -0600
Message-ID: <20261130180828.2995520-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Christian,

sashiko-bot flagged three things in patches 2, 4 and 20. I'd like to
fold these changes into a v3. Any concerns, or would you rather handle
them another way?

1. Patch 20 ("Unify snd_audient_*_set/get functions for different
   types"): in snd_ctl_audient_set(), the switch that converts the
   control value has no default, so val can reach
   snd_audient_raw_set_one() unset. All current control types are
   covered, so this path is unreachable. With gcc 15, W=2 warns
   (-Wmaybe-uninitialized). I'd add

	default:
		return -EINVAL;

   and say so in the existing [will: ...] line. Patch 21 then adds its
   FU 12 case above the default.

2. Patch 2 ("Fix endianness of boolean inversion"): the commit message
   names snd_ctl_evo_boolean_get(), but the change is in
   snd_ctl_evo_boolean_set(). I'd correct the name.

3. Patches 2 and 4: add

	Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

   That commit is in mainline since v7.4-rc1, so I'd add the tags.
   OK with you?

Takashi: patches 1, 2 and 4 fix Christian's mixer_evo driver, which
is in mainline since v7.4-rc1. Would you prefer to take those
separately for 7.4? If so, I'll base v3 on them and keep patch 3 in
the series. I plan to send v3 in a few days, with these changes and
any other review comments.

Thanks,
Will
