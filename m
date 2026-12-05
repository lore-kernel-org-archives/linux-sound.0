Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490846;
	b=Hlgkz+ZnwhSKAJya2VmncDyj117nBePoqrIJB4FOjDmvlorkfd7/NyUK76S6bbbMgars
	 IrarKgfl2n5N3Qd8o6LoQq3LT92WIZeQ/wKg7a7CrddI/vdMeh3rbtT3x6u6nOI9rXX4f
	 Z80MjKMZfrCBEsLsjxyiB5tSrE5OSABXo8fpLrz0kAs2h3LCYWA2JbrTan57f7RUO/zs5
	 i9Wib8Sz06rZ9PMt0qnvwqvqFUH5gFW/7T8scKubO1Zb77ii78gi8YBjiKkbqdNqVQJBa
	 wC1WgbP+0J1pOO1jfZYfe2hqWpbFIuUW/kBHZRE5hl9+oM1MoKKL+9qFYKIr9d0GFmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vdFAvu9kC4/7J2NubaGIgcaa7Jz0WNONPLhI6P7dX4o=;
	b=dgI9dhTrJeYpjpe8flDpjh8iif7RgfwIzkrt4S1WF8QqQ+g3ZoVm6zBjtuCGmlkheC0b
	 EEr819p/MOrLG9Xd4wOF8dIUDWlWxmsgprlZLDIDsgbp3+FVajuoLUlvPUz+OsYefGLHH
	 wc/IbXzZtWVB5AozLjAYA/tITuRp1hoh8GGhtpIfK6+SAqVZzCdPnBQRMqElSHa4iv3ur
	 4WelWXcu152Pncda7Nu9823mcV1wTuerGe9twE8U2RFIUKhBSqa1QKqPqi/trBfdKXB0m
	 DS7sFb2PueO22gvc+6EPEeTuX7XmqaLHwy6cyWOxNwGuHDv/NJ/XoBelep3UUhG+OeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/HDiRAp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED47C606A31F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 17:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/HDiRAp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490845;
	b=NIbammKQxlel5pZhexC6UUwoCVQUkPTQijCsEg18OgPeD/+TSJBh7TMkjWrWVZZ8FP6l
	 yQ036W9eJ9Sar4dwZEnH0kEdWbMmOazagd+uih4Hx/D+l99Dw6JIM9Ju0AAW0MkArsHRr
	 ut1tenlwQ+TfmsxMmanFpeNLGLBxAyeGDEDhV7FGH/QJeSLLSWGMlUGkmF5XZCa5i6xtV
	 GlsVHOmPfEIMEo5xDu0uxlNlMQtm/kFU+wzUiIEmuMEUE4djaenGaV2gemvHaDHVk7L4t
	 +yth59xrxabD4FYIxUpyxS9/VEk+v3ceNwFI+amcoJLHlzi6ow7ZZYTmxfjXFxGGXxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490845;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vdFAvu9kC4/7J2NubaGIgcaa7Jz0WNONPLhI6P7dX4o=;
	b=vcwcnRPZCh+ntdpF7nmkolyweKLMl4LG3k5/2cGYuj8cLoDtclbRhUGQpblc0zxA9hZm
	 AYwOKPf44F+Ri6vxme0VKrOFRgEpGqejjQzyukKJIONNifWx8k5l+EUDhIZXtQIzo5I88
	 ETMMl/9xNKYXZdKHgjpG0ZvyLQNlXWYo8Jetcx/Qdh60wVWH6MLDKvVxf+Rtb0BPxVU/v
	 8IwGMLm5rvO5yFp9zQFG6chHT/rZUxfvUYpQa6gzMGhoSLFYpfzK0XOjI4BJyKEoAO5QN
	 hBSJ8S/YZQecnYXPJ5w4meYpk/h2cj9wVx8iv9nxofJe3YWiTgOpE+0w2pm25zVsszQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B65D41F00A10;
	Sat,  5 Dec 2026 17:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490845;
	bh=vdFAvu9kC4/7J2NubaGIgcaa7Jz0WNONPLhI6P7dX4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H/HDiRApbs6KPyYsLnn3sjZCeO9EqS91QVakeQFj2PhmuvBXjyUvO64qX+fVezEmC
	 PZYbgrYJC2F0Z4c+bQdErDS5KMLiMuKOLthzv7BNe+hFKmaJMNauCmpMQYrtzHWTPz
	 b8UqY8eH6wdIp/q+ukOiy4jyQKBTf0dPNN81R342Ds2I3sXOSOWwN8RWdWRVBT9rIz
	 ZUAsRIGHNImcV2kVno38xLwArwHZxwPEweQs2gsU984LV8fcXZFhA0uKTYdd4WPQJb
	 AMuo11Wao/V0rpj1/q5oM75f++QvMWwU3FSVI36qIQI5GxxB8H/2NyyD3/unOa4yVE
	 cO2xoYBU1FDLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 479F4503DF;
	Sat,  5 Dec 2026 17:14:04 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:14:03 +0800
Subject: [PATCH v4 1/3] ALSA: bebob: bound the channel position walk to the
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
Message-Id: <20261206-firewire-avc-bounds-v4-1-d90e91e0088e@gmail.com>
References: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
In-Reply-To: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490842; l=3918;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=IQFB+/Nlj9LYZMD8r2fxgWtMvb2Yvw93/4w6JVdyARs=;
 b=mZrqM7kKMa5Sz/1OWNG9nAC2r/jHSZF0j6dM0BWb3mP1CPCXL59dYM1bGni5YBGvtP5Sg+YsN
 w+M9gxWLzlnD0UlqyCuO82GGQaoeOBeY9EgRosGgFlizvSXoW9JuGIg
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

v4: No change.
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


