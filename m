Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911464;
	b=3+bQ5EkEkYhhGr7sIdAEjZEXnDopTuo+C80Q1xhOiew3dxL8xmA0z4rcthsV4XuQEkd5
	 v8wSpJdOp14SY0QLZV9ff/8oO3qciHKidm7lDnWpERHjn8Gr9L37kZspXz91twraEvzaT
	 hzfKfxicOw+mVr2fNFyK5Vj7xwdRl5LvZ82pwWXx/9Apsgm9DLwzCQA9mnh6dOPQY2PAy
	 2IYaYivBnsG8V6/Cup1uSydelCZV7NxXfSqsC9zyUETRtrBthR2y+N+QkMuSYHoTLY+Vd
	 B1CVK0zFW+66nUHXz9t0Drb3oQj7Qn6VcV6egIWQNmSvv960150OQguzIoAXeqPjN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ExifE+fcvMVVGML7P3YYLDelNiWkYKF7NvtQC9waENk=;
	b=odGL80kWbV+X3l7+rvXRf98pt6BpCaxdj7tuOwldnk9I7ZZ2toSsLY/cKXFpfodjdgty
	 EG65SWd+vcMZ9z8TAGyMSuuTE01OneC/TXBeD0asjY2hz1RngvogQNl0UTY1UGqV1KK+0
	 HSB4ynvmYNh7rvKeRiTkfoqNGh80meW0qTIrhu+GzAHJQPlXUwniuQ2xAhnTqxw71uJmI
	 vnJD4zTruCkpS1JboCiiIYwBiHF+L+FbnQUD6h3u/SVqAvma8tFdE26lNfe4wy5KNp+Gg
	 Su2rKy0It/UYQplDg97fMC5kKwS+Uzj28ujrXtA2hf4c1eNg7USKuysHbPyosZEo84w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VA53g49Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA270606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 03:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VA53g49Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704311F000D9;
	Tue, 22 Dec 2026 03:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911463;
	bh=ExifE+fcvMVVGML7P3YYLDelNiWkYKF7NvtQC9waENk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VA53g49QQ/z/Z3rsmFyHhzfqfK6QVQkgUYKNc7GL9ctpcEGBdPNF+bAOraftwAc8h
	 s7NcpLbXM+NBXYqpQJBgbalzQEw6hyzNu2l+H7KaK1hKriEHsTzHSuFI3aK+2uChLV
	 Du6izn4SN2pC5408Lslha/Mj/zLBhAQUMcevh5IsjMwSyWybHKzl64LojP9VrXbZnO
	 wsHy5VdzczeOlmHqx8srYct0g7X5cerGgKnEHj/oWXD9QBxto+PI62gEC/BKfPyo3A
	 RRCsMM6sBCxSsD7SruZP59gW5pmWirH+QyGM8x2fXTEhckeInvwofQMbR9hAeiVM+9
	 kv8fDI13XlkTg==
Message-ID: <sashiko-outbox-283724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: ump: Validate group bounds in
 fill_legacy_mapping()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dave Tian" <3474749622@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_F43F8E041C383446AEB2666474655F3B7308@qq.com>
References: <tencent_F43F8E041C383446AEB2666474655F3B7308@qq.com>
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
Date: Tue, 22 Dec 2026 03:51:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: ump: TOCTOU race in fill_legacy_mapping() bypasses
  group bounds check
--

commit 7446d11f4ca211b0335406cb657abd4e85fe4eeb
Author: Dave Tian <3474749622@qq.com>

ALSA: ump: Validate group bounds in fill_legacy_mapping()

This commit adds a bounds check in fill_legacy_mapping() to skip UMP
function blocks whose group range exceeds SNDRV_UMP_MAX_GROUPS before
shifting into group_maps.

> diff --git a/sound/core/ump.c b/sound/core/ump.c
> index d5a5322082f1a..786572cd24ce9 100644
> --- a/sound/core/ump.c
> +++ b/sound/core/ump.c
> @@ -1338,6 +1338,9 @@ static int fill_legacy_mapping(struct snd_ump_endpo=
int *ump)
> =20
>  	if (ump->info.flags & SNDRV_UMP_EP_INFO_STATIC_BLOCKS) {
>  		list_for_each_entry(fb, &ump->block_list, list) {
> +			if (fb->info.first_group + fb->info.num_groups >
> +			    SNDRV_UMP_MAX_GROUPS)
> +				continue;
>  			for (i =3D 0; i < fb->info.num_groups; i++)
>  				group_maps |=3D 1U << (fb->info.first_group + i);
>  		}

[Severity: Medium]
Can a concurrent fill_fb_info() update still bypass this bounds check on
fb->info.first_group and fb->info.num_groups?

In snd_usb_midi_v2_create(), start_input_streams() submits input URBs
before create_blocks_from_gtb() and attach_legacy_rawmidi() run.  For a
unidirectional input endpoint, parse_ump_endpoints() skips
snd_ump_parse_endpoint(), leaving ump->parsed false.

While fill_legacy_mapping() runs unlocked, an incoming FB info packet in
input_urb_complete() reaches ump_handle_fb_info_msg().  With ump->parsed
false, is_fb_info_updated() and its static-block check are skipped, so
fill_fb_info() overwrites first_group and num_groups without validation:

CPU0                                CPU1
fill_legacy_mapping()
  check first_group + num_groups
                                    input_urb_complete()
                                      ...
                                      ump_handle_fb_info_msg()
                                        fill_fb_info()
                                          writes first_group, num_groups
  1U << (fb->info.first_group + i)  <-- shift-out-of-bounds

Because fb->info.first_group and fb->info.num_groups are re-read in the
loop and shift after the check, a concurrent update between them can
still trigger shift-out-of-bounds or produce an incorrect legacy group
mapping.

Snapshotting first_group and num_groups into local variables with
READ_ONCE() before checking and shifting would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_F43F8E041C3=
83446AEB2666474655F3B7308@qq.com?part=3D1
