Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796553057;
	b=rgedIapo94S4h7lD6w1eceBn9dEIiKM53MyFLHsyrWjgNbEb4u0/e8hY2buhNlWuoVIL
	 l50f4qkFqNKW/t0t6X+tLKZ9LSt/zpch9ijuDd6t+yV05ipC+3pLUi3ASGmuBAreNTFtY
	 ge+OMynLVzjJIRbz9/Xzr5CkUHJ+p0XoCwCbkOToZq9gwZT+y97bNmUO9ZnPKPYUbBWxl
	 pofmOT4TnzjYEv+6SHwrG/cPgo/SyuzJ/m8fQhcHI2PXvP35IeO89fqClMEVYwoTBuYcm
	 rBd65PzuLLJSc/atDcOkj2uofLcpVzIGDie+DyVEUjp1uSpm2oGrExeUxg5jxVMn40w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553057;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Us++M3Oz70LfBbqL0rmce9a8Co0cvSs5lvbMrhn546Q=;
	b=N2NfvSRbE+6urS37a7ANdTGYpkRhriZYMEUhKoa4bUGtkQVP23m+mqrzWPtYL3BHUaxn
	 pg5LSgIKJM/eZRR2FDTcISFCSugekd2BU2SNEvfld0a/QFyrnSHzYJ7ucoYFLYoMnYyBg
	 nt34V4pCv1290vTK+jJKwBnW8MiYFSzMQh7Xj2/UF5gF9mHzqfngiVlCkwVFyuwLXXlZ1
	 1amvMb5QMUTVPUahxj5uJq3EE6/HKVlbux65Zvri9tYDgDgmr/drIuqjFpKOGcm6eg5ZS
	 g1WuLfnQaly9HBtv5j/TXlM1KekY1mDUr+UU12xgwkIktfSio2b6OpiSHpB8DeMTFbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ3BpH+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1AF606A32F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 10:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ3BpH+x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796553057;
	b=NWUE21dknKDCfLdEM4v0M6udnOssNaNm1thdN00CBYU59Srz34Un+Xpvm5eRxneLo/Ob
	 lweMV+VVru7PrNFNioqWs0Ldm4CxaHzqJQtac1lTXiXka2lfItQkJslIdT1Dkg3d3mPwR
	 e6aZmPykPwbQr5b9tOt9v8C4R08A3lHx3W5sZ90BER9jNlm/ms6EiG/Ef0cCjQSlMF4ca
	 bryCTP6zAun/FP5sFEVYfwVLVfrJCSEXtEd4JCvWGiY4h9zMSENyJ3Di6+heI/riDakQ/
	 nkynRrLuad9RjfOhU+z8rbG46ztIV/rCiF1E2OicGjjZvrG7aMWD9T3w5z6XN0YlIuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796553057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Us++M3Oz70LfBbqL0rmce9a8Co0cvSs5lvbMrhn546Q=;
	b=zHBRWW8G9a0Mh1xq+z9IZX2U20daq139u5GxuuniksBD4c36utKA2RLolEpLgetKMfEM
	 Obs/22bm7x08uzqwU22G0OP8zpMM3x7Op0FP5zZfLD2popRJSOXRg7SgxC5FGFkOAtjYe
	 yT57fBAA80IDRCEssUHdKQVsBH6qpdjUkqdd3hKsFdhIFzCXL981SKm18x28LscBki6Gk
	 z1DEm+yZ6agFwWcQi4XaJXIBq2cS/oV9+jQFvb9Bt87DKd8lYRrHfbhYX9NveCWb9Mt7q
	 n5Ml3plRMuXdKEaI+CUmHv8A/ORhGbM39/nXGHQNT0wqZBdyK0HX4NBsR7WvKZa/55w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65CDD1F00A10;
	Sun,  6 Dec 2026 10:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796553057;
	bh=Us++M3Oz70LfBbqL0rmce9a8Co0cvSs5lvbMrhn546Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iZ3BpH+xsaEomiUhiv0XEEWc7CQGL4F8eK+iLARZ008lHIYb+LvAETyxZclPFvnJl
	 0heyFSSQg7UzZl/sE9b/JYja8TcMFVE9yDhBC5tqqqzv1JO1BnIqvKCW+o8V90b/7J
	 y2I2t4ITjkKHaHGe5YU6AVcB7tDcuDtcs3C9OIFfnJ0IDBzUiWAMf0zf/oYahPYQP/
	 mjwGhojY3UDk64rFS1hczYJZgOSVimpnaoGTYPbd5atcMmdR2ZYGnLxIZIpF2Yajqy
	 FbQgEA9+3ObBmIJ3TZHcYGo1JHBlqwgLl8HwW5/vNJUSffV6FFtJDelHBX1AgmxL/R
	 COS8YXALSqbjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6BA750709;
	Sun,  6 Dec 2026 10:30:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 18:30:57 +0800
Subject: [PATCH v5 3/3] ALSA: oxfw: bound the stream format entries to the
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
Message-Id: <20261206-firewire-avc-bounds-v5-3-90b1f7e5ac3d@gmail.com>
References: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
In-Reply-To: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, Takashi Iwai <tiwai@suse.com>, 
 Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796553054; l=3138;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=G43bratzKxD8Fle7wcgu3G71WQXx0L2cFomrK9mit4w=;
 b=mYqLU4MqIQArxSi6tYVdfnavUW9aLHdWZm4R/ncCD7JdKmXUajkQ9l/Y4nsZ9MWJ94k4qPhdC
 E7kFb+miGtFBbYl3rVeue7XzRp4ku/8JGynNJCd1wY0rSCVpWe4z7li
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

snd_oxfw_stream_parse_format() takes the number of two-byte entries of
a stream format from format[4] and never sees the length of the
response. A count of 254 or 255 can read past the 512-byte response
buffer. An accepted format is copied into a buffer of the response
length and parsed again later. A count that needs more than that length
reads past the copy.

Add check_and_parse_format(). For an AM824 compound format it returns
-EIO when the entries do not fit into the response. Otherwise it calls
snd_oxfw_stream_parse_format(). Use it for each response from the unit,
at discovery and in snd_oxfw_stream_get_current_formation(). The cached
formats passed this check.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 5cd1d3f47a63 ("ALSA: oxfw: Change the way to make PCM rules/constraints")
Fixes: 3c96101f1900 ("ALSA: oxfw: Add proc interface for debugging purpose")
Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v5: Keep one parser and check the length in a wrapper, as Sashiko
suggested.
---
 sound/firewire/oxfw/oxfw-stream.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 5e36d7153a7b..ab17e4f81610 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -484,6 +484,18 @@ void snd_oxfw_stream_update_duplex(struct snd_oxfw *oxfw)
 	}
 }
 
+/* Check the format in a response from the unit before it is parsed. */
+static int check_and_parse_format(const u8 *format, unsigned int len,
+				  struct snd_oxfw_stream_formation *formation)
+{
+	/* The entries of AM824 compound should be within the response. */
+	if (format[0] == 0x90 && format[1] == 0x40 &&
+	    (len < 5 || len < 5 + format[4] * 2))
+		return -EIO;
+
+	return snd_oxfw_stream_parse_format(format, formation);
+}
+
 int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 				enum avc_general_plug_dir dir,
 				struct snd_oxfw_stream_formation *formation)
@@ -504,7 +516,7 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 			if (len < 3)
 				err = -EIO;
 			else
-				err = snd_oxfw_stream_parse_format(format, formation);
+				err = check_and_parse_format(format, len, formation);
 		}
 
 		kfree(format);
@@ -664,7 +676,7 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
 
 	/* parse and set stream format */
 	eid = 0;
-	err = snd_oxfw_stream_parse_format(buf, &formation);
+	err = check_and_parse_format(buf, *len, &formation);
 	if (err < 0)
 		goto end;
 
@@ -746,7 +758,7 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
 		}
 
 		/* parse and set stream format */
-		err = snd_oxfw_stream_parse_format(buf, &dummy);
+		err = check_and_parse_format(buf, len, &dummy);
 		if (err < 0)
 			break;
 

-- 
2.34.1


