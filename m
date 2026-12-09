Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801832;
	b=CxSznxeKZ5VsUoHpucgvrXjUgVwjVShEtVx9SXl4AR2cRxQozPq5BzBhcdlKw3tKmaI7
	 4shdzpPpSH5mkRJecazmlAsQ2gYSOoyb4WgHMK10mlSDLuEW6OMBT39/7a6UeBw0CBgKt
	 hS+srupzfyPVJ3YenEGwobSHsKrxA0/DoLfO8PBuIydrRVsGSf2Z8rmN0xzFNcmcc7DnU
	 vDekiZ7/C3QqFa9vchVbrAG0AjFiZImhU8JJ/5PdGlIKdxqbcZQoNAOmbCxU63qH+YwMA
	 OzVB7vhd9eMGhL0bvhbiVldjErSDU35yaoNpa1LEF3GS4a2hmDVfagJw+mni/ckIldw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oWDDvFchH+0yUo6sSE8f9QZbCcRn8xR2eqlWv22QCK4=;
	b=naXp+EgLbaj1nPqbm2u6Bx5VThkh8E1/auJdw6jX7oK9+Ow0VjvV7oqnV/OhhmVYvukc
	 Qw4Jf8VKDzzhxQ24rzWmZpbCgHvb8p5eUgWCzXgKQRJ/DK9MsecTsVcmLqG4QYEMERl2P
	 UwmqkrqDpuROL6QczqSZpq3DM1WeTrzjBLMTYxDua8oNmXYRfn30GI5HMp+ubW85EcLh7
	 JqoYuPHyfQdbohywo3r1U/vPySUwHC8zCGJQQAIS9PgCB3hcLfePGWUd3j1Y5r8ik+YYh
	 tgP2mm1vcueOvg5cE+afhV5HwyY6ZQWR2p2pK4iuitebXBL+5nPIwfJGcRVUKU7O7zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AI8ZvaKg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53528606A330
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 07:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AI8ZvaKg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796801831;
	b=iEjkkeBNVi66+bSIJy0MK0hXAicSHaXIUVh0fkWUZghtegRh+yQvy3gdySmLj9RDnClz
	 r9FLzQSAt/hgenhbC/8FOoqdmEcXE7/sFY6FqfQK8hZCKsfzhPM6yf/rsS9qPWMlN5Ih3
	 PApxTH6utw2M++7tcU4rANzfeSIRrU47oAi8fK1HVTve0lX1HgNFPwSX91OF3DYNtdRwR
	 lMitTxcjMxEkAqSa9ZoRhWzQxhB8JCsmOM8JLYx9wnVcqjYVZtUCuw2M5VEHNEJ+MRqdC
	 Y22mxlUNADIWuhoHYtKw9WafVbnXTfs0p2Qxby3LW3Zowg3534pUQFlwwnohqqgbt0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796801831;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oWDDvFchH+0yUo6sSE8f9QZbCcRn8xR2eqlWv22QCK4=;
	b=lp4oGMxCwoR3Pk56bTQtLTVm8eUfd4HZx0xtd/rQfwRrd+C89womPspIv3rkjziL/nNz
	 L9WN7TbHdl1AUjQJ203A7rT0Wq9cbmO+9G0T5NKpbbJVb5pRQY/IumwQW6lsnwo1dLS/2
	 KpIvCWwx2kv4Fms9BMJ0WnKS3Sirt+VCwi3Ja4abA64p5g37SLQBx9NoAQyPKSc3C7cLQ
	 oP2W8mvNa+QRgKl+bNPtTezlo7WxJvYuHOoVzg9oavKYOgmc5RpKRqoI8BWqnZKFJGdnk
	 kzRN3VjlgHXS2Z6Z7kKGEtS1Tf2+XE7UsRWheUcrI6erXxrPte3AHZqn6MlLAHwUuIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47A451F00936;
	Wed,  9 Dec 2026 07:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801831;
	bh=oWDDvFchH+0yUo6sSE8f9QZbCcRn8xR2eqlWv22QCK4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AI8ZvaKg/OD2UNS6z0TZ1q1g7z3BO9HM4QFsGryuQjK2IilTMPQDO2zMwL8Ls+rx1
	 AyQeAbF2Sw8OMdpx5z/mYYoriH+hbZq4g+vrZ4zbbC8LHy24brwLxi36XKCuJQAv8/
	 +rDWzdU17OgDWQ4G6iUzFTBseOCPoa3lJcMVAbsHymjoiCYECEFv4T1A9nb/e+LVEM
	 seDuyyACeXsejUQwXvP0XXMCCqMJrDq0kBpPsIbIeaEU11L2fUWLOS7E1zGtFfmIK9
	 cNgRtp1IZOLvaXZ2JVkS4/m7v0f907bBa0pOy8gUVrryFSvcN82+PYSPXUbZa07q/n
	 7/t0fmJImivNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD0E05178C;
	Wed,  9 Dec 2026 07:37:10 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:37:10 +0800
Subject: [PATCH v7 1/3] ALSA: bebob: bound the channel position walk to the
 response length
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
Message-Id: <20261209-firewire-avc-bounds-v7-1-f7676b006292@gmail.com>
References: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
In-Reply-To: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796801829; l=3918;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=z4itv3sryaUPfX7E9QrACwFZUizEnD1+yKlrUR84mCU=;
 b=65yU9X+1sHylZ6NmJW9ZAlF0eapsg46U2xhzk03JISubCPRmPCD83XfI4TMoWod3wyEsEyMQh
 JcaoJD4FWFkBd5zm8172jN38Ip+GpS1fcDXZhK5rirOawBNIfx9nCuI
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

map_data_channels() walks the channel position response by the section
and channel counts in that response. Nothing checks the counts against
the length of the response. A section of 128 channels can read past the
256-byte buffer.

Take the length of the data from avc_bridgeco_get_plug_ch_pos(). Return
-EIO for a section that does not fit.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v7: No change.
---
 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 +++--
 sound/firewire/bebob/bebob_stream.c  | 11 +++++++++--
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/sound/firewire/bebob/bebob.h b/sound/firewire/bebob/bebob.h
index 41e019b9e24e..7891a5802f1a 100644
--- a/sound/firewire/bebob/bebob.h
+++ b/sound/firewire/bebob/bebob.h
@@ -194,7 +194,7 @@ avc_bridgeco_fill_msu_addr(u8 buf[AVC_BRIDGECO_ADDR_BYTES],
 }
 int avc_bridgeco_get_plug_ch_pos(struct fw_unit *unit,
 				 u8 addr[AVC_BRIDGECO_ADDR_BYTES],
-				 u8 *buf, unsigned int len);
+				 u8 *buf, unsigned int *len);
 int avc_bridgeco_get_plug_type(struct fw_unit *unit,
 			       u8 addr[AVC_BRIDGECO_ADDR_BYTES],
 			       enum avc_bridgeco_plug_type *type);
diff --git a/sound/firewire/bebob/bebob_command.c b/sound/firewire/bebob/bebob_command.c
index 022df09c68ff..2e5a43e24615 100644
--- a/sound/firewire/bebob/bebob_command.c
+++ b/sound/firewire/bebob/bebob_command.c
@@ -181,14 +181,14 @@ end:
 
 int avc_bridgeco_get_plug_ch_pos(struct fw_unit *unit,
 				 u8 addr[AVC_BRIDGECO_ADDR_BYTES],
-				 u8 *buf, unsigned int len)
+				 u8 *buf, unsigned int *len)
 {
 	int err;
 
 	/* Info type is 'channel position'. */
 	avc_bridgeco_fill_plug_info_extension_command(buf, addr, 0x03);
 
-	err = fcp_avc_transaction(unit, buf, 12, buf, 256,
+	err = fcp_avc_transaction(unit, buf, 12, buf, *len,
 				  BIT(1) | BIT(2) | BIT(3) | BIT(4) |
 				  BIT(5) | BIT(6) | BIT(7) | BIT(9));
 	if (err < 0)
@@ -206,6 +206,7 @@ int avc_bridgeco_get_plug_ch_pos(struct fw_unit *unit,
 
 	/* Pick up specific data. */
 	memmove(buf, buf + 10, err - 10);
+	*len = err - 10;
 	err = 0;
 end:
 	return err;
diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 449cb17717f0..5850357cb3da 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -255,7 +255,7 @@ static int map_data_channels(struct snd_bebob *bebob, struct amdtp_stream *s)
 {
 	unsigned int sec, sections, ch, channels;
 	unsigned int pcm, midi, location;
-	unsigned int stm_pos, sec_loc, pos;
+	unsigned int stm_pos, sec_loc, pos, len;
 	u8 *buf, addr[AVC_BRIDGECO_ADDR_BYTES], type;
 	enum avc_bridgeco_plug_dir dir;
 	int err;
@@ -274,7 +274,8 @@ static int map_data_channels(struct snd_bebob *bebob, struct amdtp_stream *s)
 		dir = AVC_BRIDGECO_PLUG_DIR_IN;
 
 	avc_bridgeco_fill_unit_addr(addr, dir, AVC_BRIDGECO_PLUG_UNIT_ISOC, 0);
-	err = avc_bridgeco_get_plug_ch_pos(bebob->unit, addr, buf, 256);
+	len = 256;
+	err = avc_bridgeco_get_plug_ch_pos(bebob->unit, addr, buf, &len);
 	if (err < 0) {
 		dev_err(&bebob->unit->device,
 			"fail to get channel position for isoc %s plug 0: %d\n",
@@ -311,6 +312,12 @@ static int map_data_channels(struct snd_bebob *bebob, struct amdtp_stream *s)
 			goto end;
 		}
 
+		/* this section should be within the response */
+		if (pos >= len || pos + 1 + buf[pos] * 2 > len) {
+			err = -EIO;
+			goto end;
+		}
+
 		/* the number of channels in this section */
 		channels = buf[pos++];
 

-- 
2.34.1


