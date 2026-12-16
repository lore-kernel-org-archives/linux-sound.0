Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410502;
	b=Kf0rQjA2u1MpCNyZLbECpWCE42/TG73nrFnl1AZesli/qEDWlM4oYoAJ4mgOakPi4mKD
	 WW5B329KZyC8uWvbk+iFkHAmodb1X/J2YdC9jyZJpaiLOR9Lua4qz2e5F5JJSfZbNik3j
	 xzXZ24NmtzFIETMeFQpvuM5M8dC0c1gUgfR/QNIiMWAxu7hjbIoRVwfRMGCrd9lU3k5kA
	 pfW6tiW/RiNOFrTU0UQt/d19vnXhG4hoIRqc0jtDLZYSz8GEW9AqJT6KkvF0SnuWwh2TO
	 phK3QsRVvrE1FSZnvrT3hDOUgFtDZjye1x6X++aaCXJpgv5jK8wMoml6g1yxpe/4xEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xwcRsWq7+hLC3hurUUJSZWX7ekRvY/z9OBf8V7qTecs=;
	b=0KJbXQGy0QNkf46zJAcFroYnK7Igg7Gm1nNL8H33QXvEAwgnWgM1ur1PBf5Bdzqgj6Yy
	 exoRP50XrepAaEIoduqCwm9VucTnOYsqqNVw1Z4jzCVPpysD/VGUo4QNLSSL/zNms19N8
	 fVx3ctSGB0dR/aC8ap1ZoUs2TOdoTtwl+Neel5QpMNyb7rmeJnb9jMyg5Mowf/6oxM1IX
	 2OBI6k6wP7PxhnWDtso4VjnXWEG7YP+4wBCweifLdkZtdKT4+8ZXBpZsKeXoCOaVn4PAN
	 Ib0gBFQm7uTdSRP25IPnlMAIO7ueXP5QjDKJFWfRFjaRAb32ZTHCDZKH9wmKXgvvnAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XEpBYh/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A10606A31F;
	Wed, 16 Dec 2026 08:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEpBYh/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA721F00936;
	Wed, 16 Dec 2026 08:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410502;
	bh=xwcRsWq7+hLC3hurUUJSZWX7ekRvY/z9OBf8V7qTecs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XEpBYh/sfDdqd30WIMzkDDvukpwNegxElmeceJDXC7aS5wwX/WsQQPUVwN9jvm3M8
	 /5bnfJ/DrVFML5YjAAQMWlC+T37zAQL7BNV1NgXg1V184V97GpYwhYJCWC3S7WWtt4
	 JV+D3ig8b9T6hKE/KgKCKIRA6Gszj1qRdR3Xp+y6Lpw4R3iE6wkqnlUBBaAlPKPGXm
	 feMXQREmK24JdifdPHZgpqYoSLXSmRIIgNjrZYdsE/m5+MOz2iAtK5jyekKDUK0R8a
	 tHKDqjVbosP1oKvhsiImtjcSlsogG1qdM8fjVQb9qFrFCCLqrUvwZn5IEarFvA+HVA
	 cIKxqoYmRL3rQ==
Message-ID: <sashiko-outbox-272538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 22/25] ASoC: qcom: x1e80100: register WSA speaker
 thermal zones for speaker protection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-23-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-23-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:41:41 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ASoC: qcom: deadlock on qcom_apr_rx via
  audioreach_get_sp_vi_t0()
- [Medium] ASoC: qcom: x1e80100_snd_init() leaks dangling tz pointers on
  jack setup error
- [Medium] ASoC: qcom: unsynchronized calibration mode and watchdog
  races in audioreach
- [Medium] ASoC: qcom: audioreach_vi_calibration_event() caches 0 degC
  T0 when unread
- [Medium] ASoC: qcom: NULL tz slots clobber calibration T0 and warn if
  !THERMAL
- [Low] ASoC: qcom: x1e80100 omits WSA_CODEC_DMA_RX_1 from SP thermal
  map
--

commit c12bccac93665277ba1450fc2e3308bc21308b5c
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protec=
tion

This commit looks up the thermal zones of WSA884x VI DAIs on the
WSA_CODEC_DMA_RX_0 link in DT order, registers them with
audioreach_sp_register_speaker_map() during link init, and clears the
map on link exit.

> diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
> index 582136b39fefa..18c0265d2fc6a 100644
> --- a/sound/soc/qcom/x1e80100.c
> +++ b/sound/soc/qcom/x1e80100.c

[ ... ]

> @@ -162,6 +164,49 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_so=
c_pcm_runtime *rtd,
>  	return 0;
>  }
> =20
> +/*
> + * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
> + * which is the VI channel order.
> + */
> +static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rt=
d)
> +{
> +	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
> +	struct snd_soc_dai *codec_dai;
> +	unsigned int num =3D 0;
> +	int i;
> +
> +	for_each_rtd_codec_dais(rtd, i, codec_dai) {
> +		struct snd_soc_component *component =3D codec_dai->component;
> +		struct thermal_zone_device *tz;
> +		struct sdw_slave *slave;
> +		char tz_name[THERMAL_NAME_LENGTH];
> +
> +		if (strcmp(codec_dai->name, "VI"))
> +			continue;
> +		if (!component || !component->dev)
> +			continue;
> +		if (num >=3D ARRAY_SIZE(tzs))
> +			break;
> +
> +		/* The name wsa884x registers its thermal zone under */
> +		slave =3D dev_to_sdw_dev(component->dev);
> +		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
> +			  slave->bus->id, slave->id.unique_id);
> +		tz =3D thermal_zone_get_zone_by_name(tz_name);
> +		if (IS_ERR(tz)) {
> +			dev_warn(rtd->dev,
> +				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for =
this slot\n",
> +				 tz_name, dev_name(component->dev),
> +				 PTR_ERR(tz));
> +			tz =3D NULL;
> +		}
> +		tzs[num++] =3D tz;
> +	}

[Severity: Medium]
Can registering NULL thermal zone slots overwrite userspace-configured
calibration T0 values with 0 degC?

Because tzs[num++] =3D tz increments num even when tz is NULL,
audioreach_get_sp_vi_t0() writes 0 for those slots while still returning
min(count, sp_speaker_map.num).  In audioreach_vi_calibration_event(),
the loop checks i < n and unconditionally overwrites
sp_vi_r0t0_cfg.t0_cali_q6[i] with 0 instead of keeping the T0 userspace
wrote.

In addition, without an IS_ENABLED(CONFIG_THERMAL) guard,
thermal_zone_get_zone_by_name() always returns ERR_PTR(-ENODEV) when
CONFIG_THERMAL is disabled, logging a dev_warn() for every VI speaker on
each card bind and registering all-NULL slots.

> +
> +	/* Also drops the zones of a previous bind when none are found */
> +	audioreach_sp_register_speaker_map(tzs, num);
> +}

[Severity: Medium]
Can registering the wsa884x thermal zones cause
audioreach_vi_calibration_event() to cache 0 degC as T0 during
calibration?

On a freshly booted system before any PA-off temperature read has been
cached, wsa884x->temperature is 0 while wsa884x->pa_on is true during
calibration playback, so wsa884x_get_temp() returns -EAGAIN and
thermal_zone_get_temp() returns -ENODATA.  audioreach_get_sp_vi_t0()
then writes 0 into vals[i] while still returning sp_speaker_map.num, so
audioreach_vi_calibration_event() stores 0 degC in
sp_vi_r0t0_cfg.t0_cali_q6[] and sends it in PARAM_ID_SP_TH_VI_R0T0_CFG
on later Normal-mode playbacks.

[Severity: High]
Can calling thermal_zone_get_temp() on a wsa884x zone from
audioreach_vi_calibration_event() deadlock the qcom_apr_rx workqueue?

Both q6apm (graph_callback()) and q6prm (prm_callback()) run serially on
the single-threaded qcom_apr_rx workqueue.  If any registered wsa884x has
pa_on false and is runtime-suspended when the calibration event arrives,
reading its temperature triggers a synchronous q6prm clock prepare on
that same workqueue:

qcom_apr_rx:
  graph_callback() -> audioreach_vi_calibration_event()
    audioreach_get_sp_vi_t0()
      thermal_zone_get_temp() -> wsa884x_get_temp()
        pm_runtime_resume_and_get() -> swrm_runtime_resume()
          clk_prepare_enable(ctrl->hclk)
            q6prm_send_cmd_sync()
              wait_event_timeout(&prm->wait, ...)  <-- self-deadlock

This stalls all ADSP GPR traffic for 5 seconds per q6prmcc clock until
timeout and causes T0 readback to fail and record 0 degC.  A concurrent
userspace read of the Speaker Protection T0 control can also hit an ABBA
deadlock if it holds sp_speaker_map_lock while waiting in
q6prm_send_cmd_sync() for qcom_apr_rx, while qcom_apr_rx dequeues the
calibration event first and blocks on sp_speaker_map_lock.

[Severity: Medium]
Are the calibration mode and watchdog transitions in
sound/soc/qcom/qdsp6/audioreach.c missing serialization?

Because audioreach_sp_cal_watchdog_fn(),
audioreach_trigger_sp_calibration(), and
audioreach_sp_finish_calibration() do not share a lock or generation
counter, a concurrent finish from an earlier run can cancel and reset a
newly triggered calibration:

CPU0 (watchdog / finish)              CPU1 (new calibration trigger)
audioreach_sp_cal_watchdog_fn()
  cmpxchg(&sp_operation_mode,
          CAL, NORMAL)
                                      audioreach_trigger_sp_calibration()
                                        cmpxchg(&sp_operation_mode,
                                                NORMAL, CAL)
                                        schedule_delayed_work(...)
audioreach_sp_finish_calibration()
  cancel_delayed_work_sync(...)
  WRITE_ONCE(sp_operation_mode,
             NORMAL)                  <-- cancels and resets new run

Three related races exist in the same state machine:
audioreach_sp_finish_calibration() running between cmpxchg() and
schedule_delayed_work() in audioreach_trigger_sp_calibration() leaves an
orphaned watchdog that aborts a later run early;
audioreach_sp_cal_watchdog_fn() flipping sp_operation_mode to NORMAL
before calling audioreach_sp_close_vi_run(NULL) can abort a newly armed
run while leaving its mode in CALIBRATION; and error unwinds in
audioreach_speaker_protection_vi() and audioreach_set_media_format()
ignore the return value of audioreach_sp_close_vi_run() and
unconditionally call audioreach_sp_finish_calibration().

>  static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
>  {
>  	struct x1e80100_snd_data *data =3D snd_soc_card_get_drvdata(rtd->card);
> @@ -172,6 +217,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runti=
me *rtd)
> =20
>  	switch (cpu_dai->id) {
>  	case WSA_CODEC_DMA_RX_0:
> +		x1e80100_register_sp_speakers(rtd);
> +		fallthrough;

[Severity: Medium]
Can x1e80100_snd_init() leave dangling struct thermal_zone_device
pointers in sp_speaker_map if qcom_snd_wcd_jack_setup() fails?

thermal_zone_get_zone_by_name() returns a raw pointer without taking a
reference, and when x1e80100_snd_init() returns an error from
qcom_snd_wcd_jack_setup(), ASoC never sets rtd->initialized and skips
x1e80100_snd_exit().  If a wsa884x device later unbinds and unregisters
its thermal zone, audioreach_get_sp_vi_t0() passes the freed pointer to
thermal_zone_get_temp(), causing a use-after-free.  Registering the
speaker map only after qcom_snd_wcd_jack_setup() succeeds (or clearing
it on error) would avoid this.

[ ... ]

> @@ -220,6 +267,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runt=
ime *rtd)
>  		break;
>  	}
> =20
> +	if (cpu_dai->id =3D=3D WSA_CODEC_DMA_RX_0)
> +		audioreach_sp_register_speaker_map(NULL, 0);
> +

[Severity: Low]
Should WSA_CODEC_DMA_RX_1 also be included in the speaker thermal zone
map?

x1e80100_add_be_ops() enables VI multi-direction codec support for both
WSA_CODEC_DMA_RX_0 and WSA_CODEC_DMA_RX_1, whereas x1e80100_snd_init()
and x1e80100_snd_exit() only register and clear the map for
WSA_CODEC_DMA_RX_0.  If a DT places VI codecs on WSA_CODEC_DMA_RX_1 or
splits them across both links, those speakers are never registered and
their T0 control reads 0; aggregating VI zones at the card level in
late_probe and clearing them on card remove would cover both links
without overwriting the global map per link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D22
