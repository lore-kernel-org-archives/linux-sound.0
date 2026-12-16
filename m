Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409631;
	b=oV5QewsedApoETlLCQIk/e8xjClA3/UlTACx60D2u/zQgpkiPyEw3r2TGZpTvNGd/AL9
	 sZguQp5afEM/U1tEJW05WVrLHIIP+NueOgnC/9njBVfAK78FO4XC/eyMgmTdVbMGZHxB2
	 9ZrR4AFEgJZ5nCU9IMcG42XpW6J+hhSyMRlaPJG8kaXfP0ePaeQC9Mp8ksxLIQKsFTpd6
	 zb/ITSTr9xeMO9cRCMcUAzmyh+FS2ZP82DC3Ze1e571ZQuAg5fIqAyCZcgqT/i2dQpiGd
	 /PdwMX7kHhO/CAOs9Xrs5M7vHqUttSeTCPr4OsuzJeUEvxXsX1cWNJ+U6FfD8E4cxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PzXNMn94YKcu5i53YxMaOVPHtmyEotCgGiXkfcbfrWA=;
	b=JXaoNdHvjbRxfxZcD4Ewvoja9zCbhfQnfaR0whipR0b9tsh6Kd9MhWzIJbpkHgNKNddM
	 Q1IZEiQHoqKNr4OnvX/pZgIGSF4GQWotGN/RPxK1hJqMx2TbVNIuPy1DujCm45uE+n73b
	 sLK3msMdyUfVe9Bh+OLFhtWkDfbA1t1rdOHnX0wGM1CqfTCgSlukDQNQvh8BDY4lSqt8o
	 dG53ZJVV/BGXbuFhR24P+2TrCWhEtmp/s89FaGRRgL19aOlXEcyZ79smiRnGftQPGLphu
	 iVM6mAyCwggd+zhQbxfdmbk6Ia3OtEggd0QXaa+64KtO8yqmUZWo+U3xJu32JqCtsow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpXCI+Ju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A39606A31F;
	Wed, 16 Dec 2026 08:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpXCI+Ju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00061F00936;
	Wed, 16 Dec 2026 08:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409631;
	bh=PzXNMn94YKcu5i53YxMaOVPHtmyEotCgGiXkfcbfrWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HpXCI+JuPYaGHvQVY2QiWnCJ495mJ26V4rnl3d+Pdz6fs0Aq9opMa4VDRR1WsrmSK
	 tTVvIBUKjSUkDjcorSkZozAO219tch82gRY64oIptlim7fSAAd0f2lh3BQB5caGy2Z
	 dVJacbDmP5ENX+MGxTuJfqGOJy2qRcoTqo/tVxJZlvRKCUJlkuHxPHOJfBAzMZLza9
	 qb59Gw1YybMNgsQT0qzNH+lBar/zcihRA9HcGvtS9dq/wXjqus12vzx5dSAD9EcItt
	 SYEK12kSkjsq98Wr6bnUNv0R4w6G665ZcskO4yL1IE43SbJBVtz3WjFjgwfkn/YDQo
	 eYU9FG1oZq9aw==
Message-ID: <sashiko-outbox-272502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 17/25] ASoC: qcom: audioreach: add speaker protection
 mixer controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-18-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-18-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:27:10 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] ASoC: qcom: audioreach: NULL put in audioreach_io_ops breaks
  topology binding
- [Medium] ASoC: qcom: audioreach: R0/T0 kcontrol mutates asynchronously
  without notify
- [Medium] ASoC: qcom: snd_kcontrol_chip() type confusion in
  audioreach_put_sp_r0t0()
- [Medium] ASoC: qcom: audioreach_control_load() ignores ops.put and
  ops.info types
- [Medium] ASoC: qcom: scontrol leaked for new SP controls on kcontrol
  add failure
- [Medium] ASoC: qcom: unchecked soc_mixer_control cast in
  audioreach_route_load()
- [Medium] ASoC: qcom: unratelimited log flood via
  audioreach_put_sp_r0t0()
- [Medium] ASoC: qcom: sp_op_mode enum count mismatch in
  audioreach_control_load()
- [Low] ASoC: qcom: audioreach: commit message contradicts read-only op
  mode control
- [Low] ASoC: qcom: TOCTOU race in audioreach_put_sp_r0t0() against VI
  event
--

commit 2f1c973a0c50d15d21d4faf6af4e728f4f3153b4
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: qcom: audioreach: add speaker protection mixer controls

This commit adds AudioReach topology mixer control tokens and handlers
for speaker protection operation mode and per-speaker R0/T0 calibration
values.

> Add topology mixer controls for the operation mode and the per-speaker
> R0/T0 pairs, so userspace can run a calibration and restore its result.

[Severity: Low]
Is this description accurate about letting userspace run a calibration?

SND_SOC_AR_TPLG_SP_OP_MODE_CTL is forced read-only with kc->put =3D NULL in
audioreach_control_load(), and this commit does not add the "Speaker
Protection Calibrate" trigger control.  This patch only exposes read-only
operation mode status and read/write R0/T0 storage.

> diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topol=
ogy.c
> index 3b5485d0f53a2..38f1bfd751a04 100644
> --- a/sound/soc/qcom/qdsp6/topology.c
> +++ b/sound/soc/qcom/qdsp6/topology.c
> @@ -1474,6 +1474,56 @@ static int audioreach_put_vol_ctrl_audio_mixer(str=
uct snd_kcontrol *kcontrol,
>  	return 1;
>  }
> =20
> +static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
> +				     struct snd_ctl_elem_value *ucontrol)
> +{
> +	ucontrol->value.enumerated.item[0] =3D audioreach_get_sp_operation_mode=
();
> +
> +	return 0;
> +}

[Severity: Medium]
Can audioreach_get_sp_op_mode() leave ucontrol->value.enumerated.item[1]
untouched when snd_soc_info_enum_double() advertises two channels?

When a topology defines SND_SOC_AR_TPLG_SP_OP_MODE_CTL with only
SNDRV_CHMAP_FL, soc_tplg_control_denum_create() sets se->shift_r to
(unsigned char)-EINVAL, making se->shift_l !=3D se->shift_r so
snd_soc_info_enum_double() reports uinfo->count =3D 2.  Leaving item[1]
untouched echoes stale caller bytes to userspace and fails
SNDRV_CTL_IOCTL_ELEM_READ with -EINVAL under CONFIG_SND_CTL_DEBUG if
item[1] >=3D se->items.

audioreach_control_load() also does not check se->items >=3D 2, so a
topology with fewer than two items loads and returns an out-of-range
index during calibration.  Normalizing se->shift_r =3D se->shift_l (or
using a single-channel info callback) and validating se->items >=3D 2 in
audioreach_control_load() would avoid both issues.

[ ... ]

> +static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
> +				  struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_soc_component *scomp =3D snd_kcontrol_chip(kcontrol);
> +	long cur[AR_SP_R0T0_CTL_COUNT];
> +	int ret;

[Severity: Medium]
Can snd_kcontrol_chip(kcontrol) return a struct dapm_kcontrol_data *
instead of struct snd_soc_component * here?

audioreach_control_load() accepts SND_SOC_AR_TPLG_SP_R0T0_CTL from both
standalone mixer controls and DAPM widget controls via
soc_tplg_dapm_widget_create().  For a DAPM widget control,
dapm_create_or_share_kcontrol() stores a struct dapm_kcontrol_data * in
kcontrol->private_data, so passing scomp->dev to
audioreach_set_sp_vi_r0t0() crashes on an invalid device pointer.
Reading scontrol->scomp from sm->dobj.private works for both paths.

> +	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
> +	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
> +		return 0;

[Severity: Low]
Can audioreach_put_sp_r0t0() race with audioreach_vi_calibration_event()
between reading cur and writing the new values?

CPU0                                  CPU1 (qcom_apr_rx)
audioreach_put_sp_r0t0()
  audioreach_get_sp_vi_r0t0(cur, ...)
    read S0 under sp_vi_r0t0_cfg_lock
                                      audioreach_vi_calibration_event()
                                        update sp_vi_r0t0_cfg to S1
  memcmp(cur, user_val, ...) =3D=3D 0     <-- compares against stale S0
  return 0                            <-- write skipped, S1 remains

If userspace instead writes S1, memcmp() sees a difference against stale
S0, redundantly rewrites S1, and returns 1 to emit a spurious ALSA
value-change notification.  Performing the comparison and update under a
single sp_vi_r0t0_cfg_lock acquisition avoids the race.

> +	ret =3D audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.v=
alue,
> +					AR_SP_R0T0_CTL_COUNT);

[Severity: Medium]
Can an unprivileged user with write access to /dev/snd/controlC* flood
the kernel log through this call?

audioreach_set_sp_vi_r0t0() emits unratelimited dev_err() messages on
invalid values without updating sp_vi_r0t0_cfg, so repeating an invalid
write logs on every ioctl, and alternating between two valid sets emits
up to MAX_SP_VI_SPEAKERS unratelimited dev_info() lines per ioctl.
Using dev_err_ratelimited() and dev_dbg() would prevent log flooding.

[ ... ]

> @@ -1525,14 +1576,38 @@ static int audioreach_control_load(struct snd_soc=
_component *scomp, int index,
> =20
>  	switch (le32_to_cpu(hdr->ops.get)) {
>  	case SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX:
> +		if (le32_to_cpu(hdr->type) !=3D SND_SOC_TPLG_TYPE_MIXER)
> +			goto type_mismatch;
>  		sm =3D (struct soc_mixer_control *)kc->private_value;
>  		dobj =3D &sm->dobj;
>  		ret =3D audioreach_control_load_mix(scomp, scontrol, kc, hdr);
>  		break;
>  	case SND_SOC_AR_TPLG_VOL_CTL:
> +		if (le32_to_cpu(hdr->type) !=3D SND_SOC_TPLG_TYPE_MIXER)
> +			goto type_mismatch;
> +		sm =3D (struct soc_mixer_control *)kc->private_value;
> +		dobj =3D &sm->dobj;
> +		break;

[Severity: Medium]
Does validating hdr->type only against hdr->ops.get leave hdr->ops.put
and hdr->ops.info unchecked?

soc_tplg_kcontrol_bind_io() resolves put, get, and info independently.  A
malformed topology mixer control with ops.get =3D SND_SOC_AR_TPLG_SP_R0T0_C=
TL
and ops.info =3D SND_SOC_AR_TPLG_SP_OP_MODE_CTL binds
snd_soc_info_enum_double(), which then casts struct soc_mixer_control * to
struct soc_enum * and dereferences e->texts on SNDRV_CTL_IOCTL_ELEM_INFO.

> +	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
> +		if (le32_to_cpu(hdr->type) !=3D SND_SOC_TPLG_TYPE_MIXER)
> +			goto type_mismatch;
>  		sm =3D (struct soc_mixer_control *)kc->private_value;
>  		dobj =3D &sm->dobj;
>  		break;

[Severity: Medium]
Should SND_SOC_AR_TPLG_SP_R0T0_CTL set SNDRV_CTL_ELEM_ACCESS_VOLATILE or
emit snd_ctl_notify() when calibration updates sp_vi_r0t0_cfg?

audioreach_vi_calibration_event() updates sp_vi_r0t0_cfg asynchronously
on the qcom_apr_rx workqueue without calling snd_ctl_notify().  Without
SNDRV_CTL_ELEM_ACCESS_VOLATILE, ALSA clients that cache non-volatile
control values observe stale R0/T0 data after calibration completes.

> +	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
> +		if (le32_to_cpu(hdr->type) !=3D SND_SOC_TPLG_TYPE_ENUM)
> +			goto type_mismatch;
> +		se =3D (struct soc_enum *)kc->private_value;
> +		dobj =3D &se->dobj;

[Severity: Medium]
Can adding SND_SOC_TPLG_TYPE_ENUM support here cause an out-of-bounds
read and memory corruption in audioreach_route_load()?

Nothing prevents a topology from attaching SND_SOC_AR_TPLG_SP_OP_MODE_CTL
to a virtual mixer widget and referencing it in a DAPM route, where
audioreach_route_load() casts w->kcontrol_news[i].private_value to
struct soc_mixer_control * without checking
w->dobj.widget.kcontrol_type[i].  On 32-bit architectures,
offsetof(struct soc_mixer_control, dobj.private) (72) exceeds
sizeof(struct soc_enum) (64), reading past the slab object and writing
src_module->instance_id through a corrupted pointer.

[ ... ]

> @@ -1542,6 +1617,12 @@ static int audioreach_control_load(struct snd_soc_=
component *scomp, int index,
> =20
>  	dobj->private =3D scontrol;
>  	return ret;

[Severity: Medium]
Does audioreach_control_load() leak scontrol for the new speaker
protection controls if soc_tplg_add_kcontrol() fails?

soc_tplg_dmixer_create() and soc_tplg_denum_create() only add dobj to
comp->dobj_list_head after soc_tplg_add_kcontrol() succeeds, so
audioreach_control_unload() is never called on error (or on unload if a
topology attaches the control to a DAPM widget).  Since neither new
control uses dobj->private, skipping the scontrol allocation for them (or
using devm_kzalloc_obj()) avoids the leak.

[ ... ]

> @@ -1559,6 +1640,10 @@ static const struct snd_soc_tplg_kcontrol_ops audi=
oreach_io_ops[] =3D {
>  		audioreach_put_audio_mixer, snd_soc_info_volsw},
>  	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
>  		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
> +	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
> +		NULL, snd_soc_info_enum_double},

[Severity: High]
Does registering a NULL put callback here cause
soc_tplg_kcontrol_bind_io() to fail with -EINVAL?

soc_tplg_control_denum_create() calls soc_tplg_kcontrol_bind_io() before
audioreach_control_load(), and soc_tplg_kcontrol_bind_io() requires all
three of k->put, k->get, and k->info to be non-NULL.  Any topology
setting ops.put to SND_SOC_AR_TPLG_SP_OP_MODE_CTL (or leaving it 0) fails
to load before audioreach_control_load() can clear kc->put.  Providing a
non-NULL placeholder put callback here that audioreach_control_load()
clears avoids the bind failure.

Also, soc_tplg_control_denum_create() rejects custom vendor ops.info IDs
with -EINVAL, so snd_soc_info_enum_double here is unreachable for enum
controls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D17
