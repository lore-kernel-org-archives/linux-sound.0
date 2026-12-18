Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574177;
	b=5SVujg3VtQ4cDbWJ3hHc2Ww1saIXJDK/WmOWzi17DmV/mDMDCaNhMzTJdOZOjLKuiY3v
	 MWJtC4QjD2fpF/6EQMcTadSGabUs4bB9wdiTGnpTg9izBrYmfnJlBSyjAOOxc59qeApgq
	 dxUiZR/7PhPbgEWeEjfWFOjwS+R0M8kar8TQKSASlPYn0XI63xp5nDuAQ8TUKnZZSoxgr
	 GP1kbC5lGXtfjDtxcQohZlpMPI7ua3gVFClWske9n9TjNScesjs7CSwdpkNQVgbt4gmfD
	 fUF/RX0tcAO00yS4YFCg2DZ6pxJNTOcGTfbCDbbI0d6tiFAhdF1J4Dk4QbJvOp/dt+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pY6Fjia+fJi0SdupeQiLuRBoSnBngi7npMpE0tyGT2s=;
	b=EZAt05EBEVoHc2M5mlVXDeuq6BYpDCv5Mhzvys/+edTW+VrTSuQr168C0Lc+OPl5fVVn
	 3xbDzDB7xQDnWTiDpd5sevdgGSPWH6XqSAvHVpaF8kMN9xC0DQ6Gk73iasx3Nq8iHI9cu
	 EyXYGza2okgTwFSlFwoZisAchPUM+zo60BtVZnb8ChM50awRJIHR3dK4ZM+ZXIT+MFL4v
	 KV8SpVEGWrHWmHCWtFa3CVLgghfVI5fypEqIdWBfEqxAFqQ1mPCEcy0zS94UkX/im1yWH
	 nS5JXC9iNZck9cIVxA0z6lD9/9j8AZF8W6moK1GSTPi8asqZ1nFw4xFIMEWO74V5PkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz2YFXCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39948606A31D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 06:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz2YFXCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979DC1F000D9;
	Fri, 18 Dec 2026 06:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574176;
	bh=pY6Fjia+fJi0SdupeQiLuRBoSnBngi7npMpE0tyGT2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dz2YFXCACrLIX8F+IC3rdeXS5BD8oVKQ5C67bXMcnde7YGXDISuxp5WA1Bx5qLPNM
	 TpQk+JO0ZbzQxW5oeJZk4kXlM0NX9hIFo8Pt3EiaW13XQF4jfShLqt/1MEq2le7qeL
	 N2mFybuPIRoD0b5TxERCraPQ8E4E5qAWDnTYyFsEfFrGqxlxzy6+aKcQUxi8kn3sa5
	 QjNZKUMz2fSJ1yqRA9M1En6l18pwxaB9WiNlxBcE5pFLLIz4S6Ndtmabtr/hS9xkVi
	 9/J0eIC3uo1mj61Ox7U5L0Vlf9wWHWZeiavxtz+ijgac2YfLQJ9GP1wLQ9iS05zu1l
	 aCiLqjIkjTSjw==
Message-ID: <sashiko-outbox-276802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work
 outside mbhc->lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218055228.47195-1-xyangxi5@gmail.com>
References: <20261218055228.47195-1-xyangxi5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 06:09:36 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] ASoC: codecs: wcd-mbhc-v2: race between Type-C report and
  mbhc_plug_detect_fn() [1]
--

commit f8af3313f38791feb1852f36b4654892afc2bcc1
Author: Yangxi Xiang <xyangxi5@gmail.com>

ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock

This commit moves cancel_work_sync(&mbhc->mbhc_plug_detect_work) outside
mbhc->lock in wcd_mbhc_deinit(), cancelling it before correct_plug_swch.

> diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v=
2.c
> index 850be84d65ceb..008960cd904aa 100644
> --- a/sound/soc/codecs/wcd-mbhc-v2.c
> +++ b/sound/soc/codecs/wcd-mbhc-v2.c
> @@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
>  	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
>  	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
> =20
> +	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
> +
>  	mutex_lock(&mbhc->lock);
>  	wcd_cancel_hs_detect_plug(mbhc,	&mbhc->correct_plug_swch);
> -	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
>  	mutex_unlock(&mbhc->lock);

[Severity: High]
This problem wasn't introduced by this patch, but can
wcd_mbhc_typec_report_unplug() and wcd_mbhc_typec_report_plug() race with
mbhc_plug_detect_fn() [1]?

Neither Type-C helper takes mbhc->lock or synchronizes with
mbhc_plug_detect_work before toggling clk_setup() and updating
WCD_MBHC_MECH_DETECTION_TYPE.  Meanwhile, mbhc_plug_detect_fn() drops
mbhc->lock in wcd_cancel_hs_detect_plug() before reading and inverting it:

CPU0 (kworker)                    CPU1 (Type-C mux)
mbhc_plug_detect_fn()
  ...
    wcd_cancel_hs_detect_plug()
      mutex_unlock(&mbhc->lock)
      cancel_work_sync(...)
                                  wcd_mbhc_typec_report_unplug()
                                    clk_setup(..., false)
                                    write(MECH_DETECTION_TYPE, 0)
                                    schedule_work(...)
      mutex_lock(&mbhc->lock)
  read(MECH_DETECTION_TYPE) // 0
  write(MECH_DETECTION_TYPE, 1)
mbhc_plug_detect_fn() (re-queued)
  read(MECH_DETECTION_TYPE) // 1
  wcd_mbhc_adc_detect_plug_type() <-- unplug handled as plug, clock off

When wcd_mbhc_typec_report_unplug() runs in that window, the in-flight
worker reads 0 and inverts WCD_MBHC_MECH_DETECTION_TYPE back to 1.  The
re-queued unplug work then calls wcd_mbhc_adc_detect_plug_type() with the
clock disabled, corrupting jack state and misreporting plug/unplug events.

[1] https://sashiko.dev/#/bug/linux-8ab7933c-7a28-4069-b887-19a2f98c1ec8

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218055228.4719=
5-1-xyangxi5@gmail.com?part=3D1
