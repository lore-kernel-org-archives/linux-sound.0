Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667133;
	b=KzNW3jLrphi6EejzlSvrZ/cS3g1IeDt6fAOvwrFLVdlruhkC8mazEoQW/K2hALQ5vt/9
	 +Jm8l5dbOwpxpvrWGfew8Kr7ovqIoey+1XFkrPF+vaVMwz0WuW3ojF/jr7BAyqe8PvMTH
	 Y3oQ2JAzdwtDHUxBJFfxUqmG1osa/kCy7IDyp2jNffwRWCQurSZg5BLFK6B5TaZcJfun1
	 cbshNfPVvpjT860xhDvWoITU7uAZ7QnzaN1DFEf0/f2/av3EBrW/R4L0ZzHha/Hwz/uk6
	 x11OySCEFwXhRSM+hEKurwdE6/S08/x53UNZMW/gcdZRHwb7PPQTfpySHDtYHOOcMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
	b=mMRrucftb6SIaJLKlyhLdmcqIVm2Y0r7IkDXEhABJOxcREJ1PVNz5R7ThYesLV/fuPR+
	 8niOyclntAQToROIghR5PN9WIEHwiF/N49CJxJS1Y11JedJDWAjyip9ElIL1gAQF8O5Dd
	 4NL5CXNnEL71x2vwnnbsYm4xRQ2wEkpHnWmBRs4mUlb2shkbiecP9RV6e/ICQaoXXiKrV
	 qpFTj+ar/lL1bP4l5ABfzONAoj+fE9cXUBwZmwoP1T/Wv8I0jNnI+FLlt6WFhM6GKcXpb
	 8p5atillrjfZ/ol6cqh3CpJqxkAc+Pncgm6e+MnoxiAb9x5pgL2v2fKkoqZjNGMjMLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzq1h18;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135F8606A331
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 07:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135F8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzq1h18
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1c00498b961so1825846c88.0
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 23:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667132; x=1798271932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
        b=VXzq1h18W8f71291ZIUXxngMiz8CIve4s7LgR2VgkghHpizoPBxzIpsDmDkW1UaVRs
         q4002DZ+t04JlkFJ5nysPo+lIqyyykORlCzGPsKgE8gDGpmrlknTAF+/zsCsmVwBwPSy
         /7VjOWVCzccSyo9rB/Xd4+Zim3jbddiBFwc5KYMmW0raBdTnCb9FJExubQtmQXVhoJ96
         rl4s3hQ/WYyffSzeyQqJr/XA9V2uChWjk7UqR93kl+An5IYp7NGh9hcoUCIrXKd/93JP
         F2drzfN0BWQw45bwvRbgmbSRYt1ZA0SDLtHyjZYHM1KFmIU0obA1U3mcNEdKjUi453DZ
         3Mpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667132; x=1798271932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
        b=qTPGN0QvPo6IN+5ixnEOJigHjj5plRkHdxpIh7GyHRQgc0S//L1a8IzPrNZObaJthq
         WGN254B/Y1j+jJLKDxd4mr2odpR8OKVsVJ+mnjN9ILuFl6gVDCOnvh9nTp0eohgeikh0
         uP14IlnHQX2NkSWBgB7X5rwmpG1Uju2TpRLiEIWbmseqEPREzzwU/8mXGcRSuMFJLehA
         7iz5ah5vjfMFA7SzHNguF3N2ibizVqstgov4NoLxHDoW0CuYV4osdgMNM2JxxnQ1qzer
         hEGOwsNzcy7zvJGZ5wKsGWERB3Oqbd/ZqxBdJwHOabezVzm80wo1bu9gcg52X3QW/9nD
         6zZQ==
X-Forwarded-Encrypted: i=1; AL+hErEhkot++ntzWZNzHNxxIkuL8KRcbrbEB2sjgS1PV3bfMuq7Fy+3MjCU6BstlyzpHzCBGquyfnKnIb1u0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/rKc1PE3Vr5SC6x9lkxAe9DVRWJaAqbnc2ssdaViE2ecBpFAS
	lBfalAt19hFCEmGJWaNZ7iIVuTkzWqP4hfF563AgxMKEUhenbUk6BN9R
X-Gm-Gg: AZFdTZe/wr92KjYghLgDd/cXU01O8rm3elSrct2zzyd7NDZqCJHTnw3UBFo0tD1tugh
	t9x5Yt6txDQWuS1OpjHoMoDvjVvBp1f7F6uGtmr3sWDY1jiRW83Yg5/iQ4EXCm6s7QVymwzLEdg
	8RNMWm5UbV3H8ClphcQngGizW1fvkVE21R7sV5zz1XgTT/IOs3znOCKdZMGkaebtX0yROLMbuux
	o9MGo9AExVG/AtrMv+i7Asjh+/lJdUQLCS/8EIrQojXeV/8jD7reghs1H6v2+jDYw2ZwOXVKVu8
	/gyv4oO/NDX+eXwVPvAwfPTit1Aihr4bz5ZE7fuPKbZAkmTbXtoH1oexrTvQ3OK4F3ljyccgyJb
	NK0Op43BJb8VctZrCJC+eESpr62kMVWNz0ofj2Q8Y+sTs2mKiszSowoibS5RIugc2NmBhIXxpnw
	F2QFk4KAEJoS/k1DdzUnhkWdplsPt6eFnK96TVnihpg7iX01kiNUrz2KpZy1ueiTOfwXvKycTzs
	OtsbbE5XPHG/1sqJMXcc27eCgRL0TXdrVj8LO/SAzzNQb07jU5RGiZgoQPkN48mWIR2r9nSwVCv
	jfUNx6cXsxL3N8OojT0Png/n42bI+j1Hsr23c5aI9Z9wnHEhueaJGoMcVT3x4dt/rcjIYVo2dEp
	3bdW6SE9bUqDWvsD4YS0I9hYy8V/YXS1oJDEr9RY14BQUGhmoKfbGqnt835dctA==
X-Received: by 2002:a05:701a:cc03:10b0:1b7:7637:2500 with SMTP id a92af1059eb24-1c1c25a561emr732244c88.13.1797667132091;
        Fri, 18 Dec 2026 23:58:52 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm4947167c88.11.2026.12.18.23.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:58:51 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: stefan.ghetu@nxp.com
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jyri Sarha <jyri.sarha@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	imx@lists.linux.dev,
	LnxRevLi@nxp.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: SOF: sof-client-probes: Fix probe_points debugfs leak on unbind
Date: Sat, 19 Dec 2026 16:58:46 +0900
Message-ID: <20261219075846.4154712-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
References: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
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

On Fri, Dec 18, 2026 at 09:40:06AM +0200, Stefan Ghetu wrote:
> The probe_points_available entry was stored in dfs_points, which
> overwrote the probe_points entry. Only the last dentry was removed on
> unbind, so probe_points was left behind and re-creating it on bind
> logged 'already exists'.

Hello Stefan,

I tested this on a Dell Latitude 9420 (Tiger Lake, SOF IPC3,
sof-soundwire card), on v7.4-rc6 with the patch applied to the
snd-sof-probes module.

I loaded snd_sof_probes with enable=1, unbound and rebound
snd_sof.hda-probes.0 three times, then unbound it once more and
unloaded the module.

Without the patch, probe_points stayed in /sys/kernel/debug/sof after
every unbind and after the unload, and each rebind logged "debugfs:
'probe_points' already exists in 'sof'". With the patch, the three
probe entries were created on every bind and all removed on every
unbind, and the message did not appear. Neither run logged a warning.

I did not test the error paths in the probe function, or probe
streaming itself.

Tested-by: HyeongJun An <sammiee5311@gmail.com>

Tested with Claude Code.

Best regards,
HyeongJun An
