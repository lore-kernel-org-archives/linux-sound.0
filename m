Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405113;
	b=i8F2SP8VUcb7OiWbXEHcI/9fbeBZDz2PXLO5l9HlGKCCLrysfSrLHkleT4IU5rUky8WJ
	 sqGczSSHfs+KEPdJoTk517zXgvN/j/MGW13AZG2F2/Gz0DF6X3CAEOBuWbS+2Ri7/PPMn
	 8Jc9HgU1XIsRPtXgsueo+M4qktVABd3rsmRRS0A8oQu3KrIubGnzoKLJ4ogYoAvyZDOoV
	 cbZcftBMMxICn9v+lqYk8Otn5mSq0xkgr0aj6TKzlW9wrHIFOOGe0ayOAEQLgmQhREcQT
	 170jKJe92XHu9LOgFyrsxMQu4ys9v6jsqVS84XZSaZZM+auJ4kLyBZMiHq22QbWV5yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UEZ+H9eZQeA1o+sFsBpJWPfQMsZ7Lsb7jB+RaNIoLQs=;
	b=zNeyTa+iW7D3Tu1aZl1qX+rcJZFFzmvBTiWRu7nFlH/ehs7+yi4lB7T8nydK5Nws4aAN
	 Q+NPC1cru4Y3FOnKBKUSFG8T2Bvceoyiy1mqZ2BvwExsu0RGEBRDB1xIPWFTbyclCxBXK
	 K+yzjNvLDyPo/08VFacqnQisvlGQIBdhKr6WlntcJVUHB+x0oTnnSjx8x0aX0EGViJKVl
	 tp1JoYneSFEOe10WA9xhfDiJnZwqSi6MudelY5zMOk5HAcTOEsOAWGfjvvV0GFrRBjolg
	 W55aLtlieW9TSVoz3t2nY0q0lVVjladut0vhzv18mRuSPoo9cHwSEwmG7LUd6ip1F2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETb1TDq+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1635C606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 07:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1635C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETb1TDq+
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-54492d8a988so137981cf.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:11:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405112; cv=none;
        d=google.com; s=arc-20260327;
        b=f4AKpgncCjPT6S6N6EQVe/crxINfS7653LBOQsl529ZW44fSKAXHC0BveoE75+Pk9r
         yH+et8hBWI+VGgU2zvWlFM5VPTbQ8/LAJRmbs5qbjUzXA1JvXHhJKVMigEOrW2aveCJ/
         slaIgGT4ExfQBZYvDwj1m74Js3cBSia03FnsBtxUCzh+kKecsxPgP3UTsso3xJZvjIdc
         j5cuhfuuC/zdo5qrDJARecKtA0+4gRV923R6Uve4tJCN4Sm4CFrY9oTclAyFhYrmGxkJ
         Fu9DWYEUMWlNsm9zJgaXhXhHhDV5iq64WBqT+5ebakJVhm9ZhIcuxQZQjYPdE2JiMDEj
         opJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UEZ+H9eZQeA1o+sFsBpJWPfQMsZ7Lsb7jB+RaNIoLQs=;
        fh=mUWfe8ro+f4IHcdy2K0JBkb/0+83Ua0WwEWLvAbX2IU=;
        b=m45i63E7JbQX9NeZJhu8KmUtwlPpQAb6Sm7OiR61c4UGeuLYR+dYRTSPA0dyUAt8xq
         5bC6NvtMCaKIiUwoEQeB4aIBwh2BAkmeiXVrzPAqdNTSoI2ek6/umjJ/VIt2C+bSxUUs
         6ZaGdYROAGViJL2wnAoq4diIAPGWfR3G4LDwaC3b1hanFY0CtVWRJZsbZEaMkrWdyGp5
         2kA4z2a5UwajtN64ALuBdk+q/eeD6dEW0QAn4JmCEQOwp2Pf49LCdIkjgq6lkN3tBEtQ
         77Mnf4L86U4vCzUL4ftR9L4g2cTS/7sdfJialHff+yHMf2/zV/SCL4Y3tMDs8QQ20k/v
         PQ7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797405112; x=1798009912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UEZ+H9eZQeA1o+sFsBpJWPfQMsZ7Lsb7jB+RaNIoLQs=;
        b=ETb1TDq+KvUGruGdxW4rguTzotvTePPOpy/9ss5mimpBNUmRaDKb6hIooBLCR19QgY
         eBq1XnrmFISZlmOunEfuI357PwV5mdk8rY7yZYVBd1Pn3FKWca50JfqqLG3kEwE4qqg+
         JZHHQHMo3jF7n+L0jRIP4jHXkqxfa45EKmRLH2PE1qn8fKPmIPS5C0PDDX5yNNgAHZxa
         G+SxOZBKWmae1QxsDxVnSfVAU1muutpwFnW/Llo9J23TVbWTf7P8bLYhD9j0/qC4lSrw
         l06qPdJcc6JFTCazYFAqG859TFeDoLc2vA4pFMAY2+JW9g2p3Itlil9E/TKR5ypkxr+i
         qkow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405112; x=1798009912;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UEZ+H9eZQeA1o+sFsBpJWPfQMsZ7Lsb7jB+RaNIoLQs=;
        b=FSyADSfZpf1sk2UXfteSvOGMUtxz3YXRVE21vBjj5gyLu4Gu//eelJ+wflw4sC+9U7
         rZQ15NhY0rHiphmTxZ3+/GeMEMSR2m3ISqyDhwnoNV5wyifMfHeExFoB0kFc2OEV4kBf
         vIpmkMWWNJlu23oAbnzgFLYAmpO4VxnBwDsps+stO3p3exJUoOj5zBdZnR6/pIEYm9sW
         YeiheVhTkbutiLcInwZLFq3YH8MHDbaYUFKqGzTV6ALNU+OllK+31I8GaRZMXo8zAiKA
         jLa/rr3Xj93f5F8eldPm22A1l3DRX9Yp/ZVkzsQo+jnB+CrRmkkfygqD7+MYPU3raHpO
         K6IA==
X-Forwarded-Encrypted: i=1; AL+hErHTDkihn6b0AEq1FpBa/OHX5CXg7dIhES3pUJ25vI/O4vraWxE2014w00n3ZTkclRB49sUDnD18ntGlGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuBH6mkLvART8pYa/ovP45FSdMRvlrQRFiVBTLeJc8bvtcWnDR
	LMEfAvWHNc6Kn+uXkVqpblWLIxSLkLafraOam0Xg1qyYqKCjFXqpAJT5XcRYuQH8Xfc3d+l4DsK
	Nw0t6xqghnzHPBJuYTXM2s6yu5BnzoaFg8mee9S2K
X-Gm-Gg: AZFdTZeFJy1/xmRI2E9hJmcsDEtxDcPcHVuHFAwRMxLTvCtwWgGgHVBELA7HU8q+wrj
	i9aZgt4SizASJnsOHtDCG5/XFgg3aaSRy4iD18FDCJvZe9mdMkk61SEc1R/nEOUeDHnzjWd51Dj
	Xekw3x48hppeLyFHQJ16s+qYNWjRq8U7mTpzkq/mL3aPwo5dFGYQONHIjxKeoSf6bQrerZm+ZFs
	BvEKyyoGpLm6f8NXNzCJyTNSFQ2wLrUTh8OCbQc3uX758rN9FhcSqRqLX0ys+ieF1zdviIIaG1Q
	tuJPD70AsdjLphjF4fxovOi/cbQsFv1tM6cL5Mub9S6g4ZK1Sor687Fa1w+cc09NvGJh9mHaxdO
	+XXWPRsGjgIyQtj9f0rqQ6dx/iMr/rdAvVzTuGvIy+U22BEJn5cy4q29fy5yU1JVwYq0oLGoN6H
	nmS+Wo/QifT6ned6o8x3Ts3AjPFMWOHsizte4b2eFU+VfL
X-Received: by 2002:ac8:690e:0:b0:55e:ddf1:a6bd with SMTP id
 d75a77b69052e-5603e397debmr6802901cf.21.1797405111418; Tue, 15 Dec 2026
 23:11:51 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_0D09965CCC38B82BCC42687FD167B71B4406@qq.com> <ea74d28e-3244-4460-aae6-cb2a85414057@linux.intel.com>
In-Reply-To: <ea74d28e-3244-4460-aae6-cb2a85414057@linux.intel.com>
From: Baili Deng <bailideng@google.com>
Date: Wed, 16 Dec 2026 15:11:40 +0800
X-Gm-Features: Aa3M54pNTl3YHZSR-nof-zuRutJZU1m3hnGU8QLdVV9aiQZNZJrLKvkqbaCufPc
Message-ID: <CADP_shL3dC7vixy0XVWR3mTeHzjy1n4wAtrKrpXTiDVEHAEW0w@mail.gmail.com>
Subject: Re: [PATCH v5] ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()
To: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
Cc: Syh-Xiong <1850029304@qq.com>, lgirdwood@gmail.com, yung-chuan.liao@linux.intel.com, 
	daniel.baluta@nxp.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com, 
	sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
	Vijendar.Mukunda@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi P=C3=A9ter, Syh-Xiong,

On 15/12/2026 12:11 +0200, P=C3=A9ter Ujfalusi wrote:
> Baili Deng (Cc'd) has a locking change for the same race pending in the
> SOF tree, also carried in ChromeOS:
> https://github.com/thesofproject/linux/pull/6100
> Baili, it would be great if you could test v6 with your reproducer.

One clarification on testing: we did not have a standalone reproducer
that triggers the live race. In our ChromeOS verification, we only ran
ftrace lock-ordering checks on bytes TLV writes plus basic audio
regression tests. I'll still verify v6 once it's available.

Thanks,
Baili
