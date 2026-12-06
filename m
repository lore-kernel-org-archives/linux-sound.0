Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796553058;
	b=0+EABILPH3sUPBOFhsVzszXBfXVymN2oIfot6/+ta/jDZLonn+ydwzJ+bJmWdMp+Dx0O
	 f8Uj9wLA0SlELaQQbAqAQHbyTlJWnhTgvdzGWmH1I7IwDybHXvEUv/LObvg5ya+JVmsP2
	 LrPVviXp733GD45Jpkite78Q9nfCMa+Mknplh25xZPR40QbNmMYJIXWUIl47w0LFH5FqZ
	 fzNUNCgTnMt91mJxciGVPPhbMZOKG9P2BXlxs3x/6e8BypTenBM6GC3piK10lBvbTic7j
	 g8sFUDxewIGDsq+PuxeZuwbgfrxIEijvd4akeoFDJdIzMidd3vYNtuH7O3dXuoQCZGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553058;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rR+yawEXb1k3gJ8hI2wIr5UuRlNPA0H/6JUSQ1DnM5w=;
	b=kDklz6WUTsv+/iiVSdDKEfNoQ9PLu8lxXyLg1WzJD8zta5w952I7znTWf3Du5UO/azRp
	 mydT+XHEYQgm4loI2FtyM5XI1pMjfTgbxs66mcAM4QacFG36vIPle+JtilOz4RmrY5GY1
	 QhQevUwkFUrTmhanR9Pfb+tdNdB80gAxSTIYVv0db5IGZuQKgn1HiU8WG8+XMMD3g051e
	 GLQTukqsMXs177JEOCGPPUOuUncc5Qix1IOM6OoAimo65Hxrmy0qQBBMjpnU+vw3uGXOt
	 rWAi1yn1PVM3IdhIAkfM/aCz3FIAb9MyYcJAhRc3npELgiZgyy1DXe7JMIUe9x5lPDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Zp071R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361A9606A332
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 10:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Zp071R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796553057;
	b=CIWPT9u1sjbpZ8+7U/S0P83kjjkMi4hwf3YVG6pk893II2shuP3NhKqyHVSFijZJ4wcF
	 G0G9Z7EwTVB2jh5+BtBTbJJ6UjgBW882556cVfOXJrtIfG5lQsxOmut9aeSBhXt7DG4ND
	 I0Syk2flsOClcNVnGbYtfEgFmgn284WWEAubks+Dou3c+SRziI8GpVoWwsDWY+vDwzywF
	 DxCN8IjK+J3ztrR+buOPqSgA2bJxzryU2WnLLe0JlqsOK90/QC7ib0siVI5ldtLRhNoYD
	 cZhISTOnz6nvnRuhiVTwp2UqKJWusubJrgqIEtZ4C9l3VSePSb0R8SQgmBjsjYVgMhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796553057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rR+yawEXb1k3gJ8hI2wIr5UuRlNPA0H/6JUSQ1DnM5w=;
	b=B5vI5Ocx4IqslAMVAilvsxCljfJ+s2qL2jzt8zacX3rjv6RN7ifog4gpid9pw8q7t3Bh
	 a7HEHurCajvWCmcSwom3cBwVQJKL16/J4+9rmKtTOUkANWDwWnu0MNCsCZPC2SS5AF0Vn
	 90vy//9/seoJW9ig5aRRXkCNtNgz8amwWvF3SZBAwNboDAsOXmc2P9bCB2J4V13rucaVG
	 P/ODvJioApv5oSf9GnWe1t0KJNylvnMJtJUbg/9wqQmfBjbUbN5KjWJWtZV2JSaw8sAAR
	 l+Z0TZa1u2SHVkR/8eW2Ue8cp5g2Wx49mTaO2L3yHFEVD1LSjgPhpDHg0LDbkqjG8Lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24C521F0092B;
	Sun,  6 Dec 2026 10:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796553057;
	bh=rR+yawEXb1k3gJ8hI2wIr5UuRlNPA0H/6JUSQ1DnM5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i3Zp071RsbAe+6DR2amO1gitl2kOmqu0sfyAdoqa+1K+57+aMFZlXTKdFGeU4KD5m
	 vO8gOcj9XalkTgpxSkl4OV/1Z+oFuuGEV2mqF9Jd8XmrUvE00BO+Smn9LrHWHTTyf5
	 zb/TTBTDoVEcpC41t9KtR3o1uYxgUX8kHkE+Fw2FolpViOL2OZFSML5D1Z04gCaIvu
	 QWvMZzLf+rsqWmESsofiZuOF3Fw+/g4fHGSTZu4IA8FGxgEXuEj+qQRoHG1O7LFIc6
	 2MDhzLob63r9oHYHmfxb/CqBtOH0Oq0a8TxqZ6dXWCH2kHt2TBYw/KZZzho/YSFKlb
	 KP/cQbRKBjJ0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A002450700;
	Sun,  6 Dec 2026 10:30:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 18:30:55 +0800
Subject: [PATCH v5 1/3] ALSA: bebob: bound the channel position walk to the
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
Message-Id: <20261206-firewire-avc-bounds-v5-1-90b1f7e5ac3d@gmail.com>
References: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
In-Reply-To: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, Takashi Iwai <tiwai@suse.com>, 
 Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796553054; l=3918;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=9KIrtbfipo4dte+MD3RHFPyyEXDycg6nT2+ks2mvmOo=;
 b=Hg7Kw+H+IkurLvlj4tvt6O1LE+R6EhyPmoG/Jns79loWu29IJL+VXId1RN8eqoXEAobXITnfz
 c9/9a3Dryc8C2aAB9QD8wgFbl7cdlQAYDBzLpJBRZzSNSMYQIzXQDOz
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

v5: No change.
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


