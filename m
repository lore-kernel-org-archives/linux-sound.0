Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409469;
	b=pjoLxr2lJvQA0YfWY+jwY9ExmsfwktV1SzFy4YX8pPbqNCH8Svcl/kGp3FRRVLqIivZF
	 LEJf67YwI4kK9KXrZU1dEarU1/73JMTcb6+E3MUx3O84rNv5xIPPG8rRMoaSOL1/Vd7io
	 +uTPfAhx/pQP5q3zfJHzCm+KTB1M7sBMwHES0RHUSBSpj98cKPweF7PrxNxm2iAcphp37
	 7ylqo4IVLIOsUUqJ4/9sVEvvtx7l81QjOUA7jZ6wnK6X1/f4H6bAkgR0WhFCDIMYaE33U
	 niNBb84mwIEQMwq3vVeYxfXmnJIOrE+nCizasS8+zCT9IzCV5Dh4mMqC7mzJmg7ib6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f6rsW4U9qyaRG/rRGs50KzdxjfkkIA7zvFgX6W8kZV8=;
	b=coRZ+D3CkB49Q0+otbhuQpWlLK9plotIOQE2HHCmgd1bU4U0GJDn86KRJM5YsdDkIm+7
	 IqWS/nxwEm5zMIvgEbyYbZs80st2J462dnu0s9YuQ38pSBSxsH867/CCuo8u0lvqDwVcO
	 w3fvKHxArdbBiuWRxqOXLZlnJJjOYpGliCT+kJufhhBiF9UNbYIJq83Q7rzBq4ltcYQMJ
	 G1wDFcNDNMK2xpuYPzrrHXO+0ao4WaE83lWHV8CVkfWZQJCt4StIl8wDNoonilRMcf3xT
	 DQRWVlt6xITHRjvukpWfijqySISnryYo/UyDZcUIcfQ2T59FyNosEEUf2Hec8wke6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqIGSr1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8579606A31F;
	Wed, 16 Dec 2026 08:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqIGSr1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725D61F01565;
	Wed, 16 Dec 2026 08:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409469;
	bh=f6rsW4U9qyaRG/rRGs50KzdxjfkkIA7zvFgX6W8kZV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iqIGSr1lxysz2pQygMsU69Q8apVpBJYjPN0uCwvu5qX58CMMtMETE1Kux0Suc+33r
	 3OwUbUnvY0/L8c2TANAxylmacA161H74o6HEzJG4syVy8Llo5NlvIG56lNmVSzJX0h
	 Yi8POUzhv43ElZKA9Bl9tZCBkBjxeBYqgHyKd6NDrfA0eVt/g426mXEiFWmb0RgF+y
	 GbcM27B6ftK11BYEmGBjnP0ay2zSWx6geqxB9DJLMGCUX/DrMbTRV+lILqh5g8Of/e
	 nJxLase+jC4oM9ZDnm4HxV1slaKWTSqCQhgHiDZH4WjM7v2jfC6jVU4LuUw4LSgKYd
	 upGktEF0QiN5A==
Message-ID: <sashiko-outbox-272497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 16/25] ASoC: qcom: audioreach: send static cfg blobs
 to speaker protection modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-17-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-17-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:24:29 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] ASoC: qcom: audioreach: raw cfg fallback sends 0-byte or
  truncated SET_CFG
- [Medium] ASoC: qcom: audioreach: audioreach_sp_cfg_walk() rejects last
  sub-word param
- [Medium] ASoC: qcom: audioreach: missing calibration rollback on
  static cfg failure
- [Medium] ASoC: qcom: audioreach: over-sized kmalloc() for single-chunk
  cfg buffer
- [Medium] ASoC: qcom: audioreach: lockless races in SP calibration
  state machine
- [Low] ASoC: qcom: audioreach: commit message contradicts static cfg
  send order
- [Low] ASoC: qcom: audioreach: raw cast drops __le32 in static cfg blob
  parser
- [Low] ASoC: qcom: missing 24-bit GPR pkt_size check in static cfg
  chunk send
--

commit 8fdfb6b424edc31a59139fdb454d707a57d01934
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: qcom: audioreach: send static cfg blobs to speaker protection modules

This commit parses topology static configuration blobs for the speaker
protection and VI modules, pads parameter payloads to 8 bytes, and sends
them in chunked APM_CMD_SET_CFG commands before runtime configuration.

> Send it once the module is configured, in small SET_CFG commands split
> on parameter boundaries, with each payload padded to 8 bytes as the DSP

[Severity: Low]
Does the commit message contradict the actual send order?  In
audioreach_set_media_format(), audioreach_speaker_protection_static_cfg()
and audioreach_speaker_protection_vi_static_cfg() are called before
audioreach_speaker_protection() and audioreach_speaker_protection_vi(),
as noted by the new comments in the code.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index bce31501cb4b0..19cbb6098fe32 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c
> @@ -2026,6 +2026,142 @@ static int audioreach_speaker_protection_vi(struc=
t q6apm_graph *graph,
>  	return rc;
>  }
> =20
> +/* Keep each SET_CFG small; a larger single parameter is sent on its own=
 */
> +#define AR_SP_CFG_MAX_CHUNK_BYTES	512
> +
> +static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *=
graph,
> +						    const char *tag,
> +						    const void *data, int size,
> +						    int chunk_idx)
> +{
> +	int rc;
> +
> +	struct gpr_pkt *pkt __free(kfree) =3D audioreach_alloc_apm_cmd_pkt(size=
, APM_CMD_SET_CFG, 0);

[Severity: Low]
Can this silently truncate pkt->hdr.pkt_size on large topology blobs?
Because struct gpr_hdr defines pkt_size as a 24-bit bitfield, a raw
fallback blob or single oversized parameter record where
GPR_HDR_SIZE + APM_CMD_HDR_SIZE + size exceeds 0xffffff (possible on
16K/64K-page arm64 kernels where KMALLOC_MAX_SIZE exceeds 16 MiB) is
truncated in __audioreach_alloc_pkt() while cmd_header->payload_size
keeps the full 32-bit length, causing pkt_router_send_svc_pkt() to send
a malformed packet to the DSP.

[ ... ]

> +static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 ii=
d,
> +				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
> +{
> +	u32 pos =3D first, bytes =3D 0;
> +
> +	while (pos < num_words) {
> +		u32 param_size, payload_words, avail, rec_bytes;
> +
> +		if (word[pos] !=3D iid || num_words - pos < 4)
> +			return -EINVAL;
> +
> +		param_size =3D word[pos + 2];
> +		avail =3D (num_words - pos - 4) * sizeof(u32);
> +		if (param_size < sizeof(u32) && avail && word[pos + 4] =3D=3D iid) {
> +			payload_words =3D 0;
> +		} else {
> +			if (param_size > avail)
> +				return -EINVAL;
> +			payload_words =3D DIV_ROUND_UP(param_size, sizeof(u32));
> +		}

[Severity: Medium]
Does requiring avail to be non-zero reject a payloadless sub-word
parameter when it is the last record in the blob?  When such a record
(1 <=3D param_size < sizeof(u32)) sits at the end with no trailing zero
padding, avail is 0, so the check falls into the else branch and returns
-EINVAL, preventing the speaker protection module from being configured
and enabled.  Checking (!avail || word[pos + 4] =3D=3D iid) would handle the
final record consistently.

[ ... ]

> +static int audioreach_speaker_protection_send_static_cfg(struct q6apm_gr=
aph *graph,
> +							 const struct audioreach_module *module,
> +							 const char *tag)
> +{
> +	u32 size, num_words, pos =3D 0;
> +	const u32 *word;
> +	int total, rc =3D 0, chunk =3D 0;
> +
> +	if (!module->data || !module->data->size)
> +		return 0;
> +
> +	size =3D le32_to_cpu(module->data->size);
> +	word =3D (const u32 *)module->data->data;
> +	num_words =3D size / sizeof(u32);

[Severity: Low]
Does casting module->data->data directly to const u32 * drop the __le32
annotation and read header words in host byte order?  This triggers
sparse warnings and, on big-endian COMPILE_TEST builds, compares raw
little-endian words against host-endian module->instance_id and decodes
param_size without le32_to_cpu().  Keeping word as const __le32 * and
converting header fields with le32_to_cpu() avoids both issues.

> +	/* Not laid out as parameter records, so send it as the topology built =
it */
> +	if (size % sizeof(u32) || !num_words || word[0] !=3D module->instance_i=
d)
> +		return audioreach_speaker_protection_send_chunk(graph, tag, word,
> +								num_words * sizeof(u32), 0);

[Severity: Medium]
Can this fallback send a 0-byte or truncated APM_CMD_SET_CFG packet to
the DSP?  audioreach_get_module_priv_data() in topology.c accepts
non-word-aligned sizes and computes nwords =3D array_size / sizeof(__le32),
so a 1..3 byte blob has non-zero module->data->size with num_words =3D=3D 0,
sending a 0-byte SET_CFG command instead of returning -EINVAL.  Larger
unaligned blobs silently drop their trailing bytes, and a blob whose
first record has a mismatched instance_id bypasses validation and
chunking rather than being rejected like later records.

> +	total =3D audioreach_sp_cfg_walk(word, num_words, module->instance_id, =
0,
> +				       NULL, NULL, U32_MAX);
> +	if (total < 0) {
> +		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
> +		return total;
> +	}
> +
> +	u8 *packed __free(kfree) =3D kmalloc(total, GFP_KERNEL);
> +	if (!packed)
> +		return -ENOMEM;
> +
> +	while (pos < num_words && !rc) {
> +		int bytes =3D audioreach_sp_cfg_walk(word, num_words, module->instance=
_id,
> +						   pos, &pos, packed,
> +						   AR_SP_CFG_MAX_CHUNK_BYTES);
> +		if (bytes <=3D 0)
> +			return bytes ? bytes : -EINVAL;
> +
> +		rc =3D audioreach_speaker_protection_send_chunk(graph, tag, packed, by=
tes,
> +							      chunk++);
> +	}

[Severity: Medium]
Does packed need to be allocated for the entire padded blob size (total)?
Each loop iteration writes only a single chunk (at most
AR_SP_CFG_MAX_CHUNK_BYTES or one oversized record) at offset 0 of packed,
yet kmalloc(total, GFP_KERNEL) runs on every runtime PCM prepare and xrun
recovery.  For blobs whose padded size exceeds PAGE_ALLOC_COSTLY_ORDER
(or KMALLOC_MAX_SIZE after 8-byte alignment expansion), this risks
high-order allocation stalls or -ENOMEM prepare failures; sizing packed
to the largest single chunk or record from the first walk (and using
kvmalloc() if needed) avoids this.

[ ... ]

> @@ -2078,19 +2214,25 @@ int audioreach_set_media_format(struct q6apm_grap=
h *graph,
>  		rc =3D audioreach_gapless_set_media_format(graph, module, cfg);
>  		break;
>  	case MODULE_ID_SPEAKER_PROTECTION:
> -		rc =3D audioreach_speaker_protection(graph, module, cfg);
> +		/* Seed the module with its static config before any runtime params */
> +		rc =3D audioreach_speaker_protection_static_cfg(graph, module);
> +		if (!rc)
> +			rc =3D audioreach_speaker_protection(graph, module, cfg);
>  		if (!rc)
>  			rc =3D audioreach_module_enable(graph, module, true);
> -
>  		break;
>  	case MODULE_ID_SPEAKER_PROTECTION_VI: {
> -		bool vi_armed;
> +		bool vi_armed =3D false;
> =20
> -		rc =3D audioreach_speaker_protection_vi(graph, module, cfg);
> -		vi_armed =3D !rc && cfg->sp_op_mode =3D=3D PARAM_ID_SP_VI_OP_MODE_CALI=
BRATION;
> +		/* Seed the module with its static config before any runtime params */
> +		rc =3D audioreach_speaker_protection_vi_static_cfg(graph, module);
> +		if (!rc) {
> +			rc =3D audioreach_speaker_protection_vi(graph, module, cfg);
> +			vi_armed =3D !rc && cfg->sp_op_mode =3D=3D PARAM_ID_SP_VI_OP_MODE_CAL=
IBRATION;
> +		}
>  		if (!rc)
>  			rc =3D audioreach_module_enable(graph, module, true);
> -		/* Roll calibration back if static_cfg or enable failed after VI armed=
 */
> +		/* Roll calibration back if enable fails after VI armed */
>  		if (rc && vi_armed) {
>  			audioreach_sp_close_vi_run(graph->dev);
>  			audioreach_sp_finish_calibration();

[Severity: Medium]
Does a failure in audioreach_speaker_protection_vi_static_cfg() during
calibration leave sp_operation_mode stuck in Calibration until the 60s
watchdog fires?  When static cfg fails, audioreach_speaker_protection_vi()
is skipped so vi_armed stays false and audioreach_sp_finish_calibration()
is never called, causing subsequent calibration triggers to fail with
-EBUSY and normal prepares to program Calibration mode.  The same gap
exists if audioreach_speaker_protection_static_cfg() fails in the
MODULE_ID_SPEAKER_PROTECTION case.

[Severity: Medium]
Can the multi-chunk synchronous GPR sends in
audioreach_speaker_protection_vi_static_cfg() race with the calibration
watchdog and leave VI armed without an active calibration state?

CPU0 (PCM prepare)                   kworker (sp_cal_watchdog)
q6apm_graph_media_format_pcm()
  cfg->sp_op_mode =3D CALIBRATION
  audioreach_set_media_format()
    ..._vi_static_cfg()
      q6apm_send_cmd_sync() ...
                                     audioreach_sp_cal_watchdog_fn()
                                       cmpxchg(sp_operation_mode,
                                               CALIBRATION, NORMAL)
                                       audioreach_sp_close_vi_run()
                                         /* sp_vi_r0.armed is false */
    audioreach_speaker_protection_vi()
      audioreach_arm_vi_calibration() <-- armed with mode NORMAL, no watchd=
og

Because q6apm_graph_media_format_pcm() samples cfg->sp_op_mode once
before sending the static cfg chunks, watchdog expiration during those
sends flips sp_operation_mode back to NORMAL before
audioreach_speaker_protection_vi() arms VI and programs Calibration mode
on the DSP.

Two related lockless races exist in the same state machine:
audioreach_sp_finish_calibration() unconditionally cancels sp_cal_watchdog
and resets sp_operation_mode (while audioreach_set_media_format() ignores
the bool return of audioreach_sp_close_vi_run()), so a late rollback after
watchdog expiry and a new trigger can clobber the new run.  Preemption in
audioreach_trigger_sp_calibration() between cmpxchg() and
schedule_delayed_work() while audioreach_sp_finish_calibration() runs can
also leave an orphaned 60s watchdog that aborts a later calibration run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D16
