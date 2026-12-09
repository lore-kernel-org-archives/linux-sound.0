Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801832;
	b=01Y+yCzxIurFpQeOyr7FQXVJ0aAsAJz5yife4VufAhdp0w2isexknk7n8mdrcOWwWyMm
	 ABxt3p4r45js+aPtUl7rdILvN3B2rMGGctX4NaJ/4BAyW5ZxBa9guADshJAVueNMJQPa3
	 yuTTvbvNfu7ix+9UgWwWx0RQiGUYH0x6VXdtQrLMU80+1+yjwsdDannpDDqM11aMVK5UT
	 8EjxdluR9do1GCqByLC7YrhP/37q4M86gDeZnwky4a8kyiEK9TER33fnD3ypEn+OMPopu
	 XicjdBn8/ZuPIHpFrgxXOuiCdmOzhZ60//SwF9mRNfqTvp+UEUOkMWm9Bv7LNINn+eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vQjoSi7P2AXlq8Q4j/sx1RuhPsbI5LoCz+k/NcxEUfo=;
	b=utun/Zz9WB5gRxR/n5bLO54HY3eq/Sa/SBcub1XfvxlOOD/4zhISe/ndlMRsOCY/xMiP
	 hQGVYhqNAZyzDgnmDjvUoFT7OhP+rOOHLgBuNVz9od95SPoWPOTA4zlnKS6V/H2ch/Gbv
	 EM3H8I8iIf5W9WkRt7F+U/PwtKBXhTmfCZ4D8i997aGR8WSQDE80USQW4KMOJACPORrH7
	 gRPdzwSdafFizL71qLSR9FXI66Z0QijSVDaHv4KwuQmxTYyhp8jcyYwC20N/D+HWMSAF6
	 nEoa/Z3N6ktIRrayMaNVYJO4ObzY78r1iIASqtH8xC1HsZmyCTVqryI3cQv/XDVbTsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV075dSu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7804B606A336
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 07:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV075dSu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796801832;
	b=t5ZILlT3xesYOEKewoo0PU6DLEE390LqJvodsLxcyJdjJjY5irtapuIXl2+mC2NQrsS1
	 GNBi75Hy6nioi42ZZpHT2EHvLTrZcEzbSysL0rX70xgFEoyrfSeoQmTKaSLAQBlLZNRCN
	 u49E3NW7OyasRuzF8RJe1nZgW87fBw652igtzOB8SfFOXkk/usSg/2lnHh7MOt0bY4Hdk
	 Z/SRbjJ6wRNWRY6uWCysUrVwi4qNz10fY3xnu7ZRtBDjNP11eKhFjbTgA+rQGpLbDt6yR
	 nfs8V81farqKbe63hSW1dvxmxa6Rf0lCipMVdOl7Qrfo36rImSw/gnF5sQN+QMT9f2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796801832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vQjoSi7P2AXlq8Q4j/sx1RuhPsbI5LoCz+k/NcxEUfo=;
	b=eRJ5/xVDN1o30Ovrg3ixEf9cnC1zk6pLowVHHYkrUuxE/mRsVpYSsjDjxfNKQ9oSF7cn
	 4tpkmhdq1pVE317pQIM9imcx3oEWeCWaKNJYl0dQ5Q4OhP+K3F8Yr9X0+fDhkgtJX8u3w
	 3HI3SeEoRfQHAaTR7b2lPXsZFAPbWrzcfzlRdXVF+AsRHNAGsVhWCDEwoZj0+A929FIFM
	 u3F5DuxTaP4pLokTBjpOiydUnsDpFcS5ICHQEBE5/z3Q0ik3bTGZG36HT7Fm2deQoy2eo
	 Mn9V1+G7YIKhmuO6vNUiQrOvtYo4xzLaf+yTDceVagbrMHDCY18MpGo3jOaUQNYM3cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DF301F00A06;
	Wed,  9 Dec 2026 07:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801832;
	bh=vQjoSi7P2AXlq8Q4j/sx1RuhPsbI5LoCz+k/NcxEUfo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MV075dSus/8H6e1aqhpXEBBdoC2+HrwoIlM3Nuo2CoQGcOhBxleZm+j3ui3K9fSf7
	 ZzhzKGFShjP62AMN2gBAQgEsjBIwqaDNzGSKI6bev1uVB9TAygQqJb36GvRv+mhOLh
	 NaPgxY60hXPrGEadrRlIZZG4aGWUHys3mA/gTLyWcyY0SFFedhHcsDBsIOV4EOk/Hm
	 vIaqP+cvZGDggQTNeSpx6g9/ics/5GK5JrTkMRRo+nYHMJrXQsZSHPkP6m3ZyubLPB
	 iK5mHXwbip7BlWSSpOlMNF9L7Smr6Df6WeV19Tey5/x2SKB3oFLRV1F8czGiDsBtoD
	 tmHdWyfD23q2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E0355179C;
	Wed,  9 Dec 2026 07:37:11 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:37:12 +0800
Subject: [PATCH v7 3/3] ALSA: oxfw: bound the stream format entries to the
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
Message-Id: <20261209-firewire-avc-bounds-v7-3-f7676b006292@gmail.com>
References: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
In-Reply-To: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796801829; l=6518;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=PwZ/0q6FulKvNcLguncqHh2rUlvZwG9beIuBsCi4GnY=;
 b=xDCRCkpDE7o93Ch9dQjIgZ9ibSWjSxD47Y1kj0L+t0zWZWoFccLrBA5GCuIJNetu6xqI7KxM+
 klHJCYRk+jmCZD4WEsAe6ZrztkZzdcz49acCjrCkukeE6z5I1c9lgec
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

Add check_and_parse_format() for each response from the unit, at
discovery and in snd_oxfw_stream_get_current_formation(). It returns
-ENXIO for a format other than AM824 compound. It returns -EIO when
the entries do not fit into the response. Then it returns -ENXIO, as
before, when an entry type, the rate or the channel counts are not
supported. snd_oxfw_stream_parse_format() now only fills the
formation. The cached formats pass these checks.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 5cd1d3f47a63 ("ALSA: oxfw: Change the way to make PCM rules/constraints")
Fixes: 3c96101f1900 ("ALSA: oxfw: Add proc interface for debugging purpose")
Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v7: Move the checks of the entry types, the rate and the channel counts
from snd_oxfw_stream_parse_format() to check_and_parse_format().
---
 sound/firewire/oxfw/oxfw-stream.c | 122 +++++++++++++++++++++++---------------
 1 file changed, 75 insertions(+), 47 deletions(-)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 5e36d7153a7b..267736f76411 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -484,6 +484,74 @@ void snd_oxfw_stream_update_duplex(struct snd_oxfw *oxfw)
 	}
 }
 
+/* Check the format in a response from the unit and parse it. */
+static int check_and_parse_format(const u8 *format, unsigned int len,
+				  struct snd_oxfw_stream_formation *formation)
+{
+	unsigned int e;
+
+	/*
+	 * this module can support a hierarchy combination that:
+	 *  Root:	Audio and Music (0x90)
+	 *  Level 1:	AM824 Compound  (0x40)
+	 */
+	if (format[0] != 0x90 || format[1] != 0x40)
+		return -ENXIO;
+
+	/* The entries should be within the response. */
+	if (len < 5 || len < 5 + format[4] * 2)
+		return -EIO;
+
+	/* Each entry should have a supported type. */
+	for (e = 0; e < format[4]; e++) {
+		switch (format[6 + e * 2]) {
+		/* IEC 60958 Conformant, currently handled as MBLA */
+		case 0x00:
+		/* Multi Bit Linear Audio (Raw) */
+		case 0x06:
+		/* MIDI Conformant */
+		case 0x0d:
+			break;
+		/* IEC 61937-3 to 7 */
+		case 0x01:
+		case 0x02:
+		case 0x03:
+		case 0x04:
+		case 0x05:
+		/* Multi Bit Linear Audio */
+		case 0x07:	/* DVD-Audio */
+		case 0x0c:	/* High Precision */
+		/* One Bit Audio */
+		case 0x08:	/* (Plain) Raw */
+		case 0x09:	/* (Plain) SACD */
+		case 0x0a:	/* (Encoded) Raw */
+		case 0x0b:	/* (Encoded) SACD */
+		/* SMPTE Time-Code conformant */
+		case 0x0e:
+		/* Sample Count */
+		case 0x0f:
+		/* Anciliary Data */
+		case 0x10:
+		/* Synchronization Stream (Stereo Raw audio) */
+		case 0x40:
+		/* Don't care */
+		case 0xff:
+		default:
+			return -ENXIO;	/* not supported */
+		}
+	}
+
+	snd_oxfw_stream_parse_format(format, formation);
+
+	/* The sampling rate and the channel counts should be supported. */
+	if (formation->rate == 0 ||
+	    formation->pcm  > AM824_MAX_CHANNELS_FOR_PCM ||
+	    formation->midi > AM824_MAX_CHANNELS_FOR_MIDI)
+		return -ENXIO;
+
+	return 0;
+}
+
 int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 				enum avc_general_plug_dir dir,
 				struct snd_oxfw_stream_formation *formation)
@@ -504,7 +572,7 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 			if (len < 3)
 				err = -EIO;
 			else
-				err = snd_oxfw_stream_parse_format(format, formation);
+				err = check_and_parse_format(format, len, formation);
 		}
 
 		kfree(format);
@@ -555,23 +623,13 @@ int snd_oxfw_stream_parse_format(const u8 *format,
 
 	memset(formation, 0, sizeof(struct snd_oxfw_stream_formation));
 
-	/*
-	 * this module can support a hierarchy combination that:
-	 *  Root:	Audio and Music (0x90)
-	 *  Level 1:	AM824 Compound  (0x40)
-	 */
-	if ((format[0] != 0x90) || (format[1] != 0x40))
-		return -ENXIO;
-
-	/* check the sampling rate */
+	/* pick up the sampling rate */
 	for (i = 0; i < ARRAY_SIZE(avc_stream_rate_table); i++) {
-		if (format[2] == avc_stream_rate_table[i])
+		if (format[2] == avc_stream_rate_table[i]) {
+			formation->rate = oxfw_rate_table[i];
 			break;
+		}
 	}
-	if (i == ARRAY_SIZE(avc_stream_rate_table))
-		return -ENXIO;
-
-	formation->rate = oxfw_rate_table[i];
 
 	for (e = 0; e < format[4]; e++) {
 		channels = format[5 + e * 2];
@@ -588,39 +646,9 @@ int snd_oxfw_stream_parse_format(const u8 *format,
 		case 0x0d:
 			formation->midi = channels;
 			break;
-		/* IEC 61937-3 to 7 */
-		case 0x01:
-		case 0x02:
-		case 0x03:
-		case 0x04:
-		case 0x05:
-		/* Multi Bit Linear Audio */
-		case 0x07:	/* DVD-Audio */
-		case 0x0c:	/* High Precision */
-		/* One Bit Audio */
-		case 0x08:	/* (Plain) Raw */
-		case 0x09:	/* (Plain) SACD */
-		case 0x0a:	/* (Encoded) Raw */
-		case 0x0b:	/* (Encoded) SACD */
-		/* SMPTE Time-Code conformant */
-		case 0x0e:
-		/* Sample Count */
-		case 0x0f:
-		/* Anciliary Data */
-		case 0x10:
-		/* Synchronization Stream (Stereo Raw audio) */
-		case 0x40:
-		/* Don't care */
-		case 0xff:
-		default:
-			return -ENXIO;	/* not supported */
 		}
 	}
 
-	if (formation->pcm  > AM824_MAX_CHANNELS_FOR_PCM ||
-	    formation->midi > AM824_MAX_CHANNELS_FOR_MIDI)
-		return -ENXIO;
-
 	return 0;
 }
 
@@ -664,7 +692,7 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
 
 	/* parse and set stream format */
 	eid = 0;
-	err = snd_oxfw_stream_parse_format(buf, &formation);
+	err = check_and_parse_format(buf, *len, &formation);
 	if (err < 0)
 		goto end;
 
@@ -746,7 +774,7 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
 		}
 
 		/* parse and set stream format */
-		err = snd_oxfw_stream_parse_format(buf, &dummy);
+		err = check_and_parse_format(buf, len, &dummy);
 		if (err < 0)
 			break;
 

-- 
2.34.1


