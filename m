Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490846;
	b=dUD/2Q+YiSDVjzzNjPR3bRYgOjCTYfwNtMaFico6kBEOd8PjsAolU/6jf67aInpCa/ro
	 qgQuBausYTwV61Tp6L4+PFn89rUN97tkCT7JsK+PCveD0Dl0BrUea03wC3EqZcNb7sgFV
	 vlYCIGu9xEbjyQSWxJl2N89NeBeBpwCUaBW3MY4j4OjGqO866ZzBUbDxH5FvPXV8/YI5w
	 VMBNt1TAckYj2ACk7GU0D5VQ4noV5U+B6ciicn3sGAWgxfi1oJrJjdjSSpz+jS5eDUSmt
	 ryNG/ZST1jguD6VDG11o3AHu7sOvT0IPcWrk9aebB1tpVDkBC9nicfGRvpSBL7WyQGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FWpts5itAYRMZzejZjMs/igkitCxNCeMAYMv+nYSIIo=;
	b=C1N72XkAVfmk1o6UrhRdc8Oa2EhLVVAZ0Ik90IZNaK8cQH657qPvGMMr+z7nsYdRgB3b
	 2NhHQr2axtrqxti/xwDjc4HFKTqEVGrMs2UikNrfUw8cUR/lPFIXSpT/fmXHCxGeG3JHS
	 lvSptZwlrrMGI4YFi3qmH9WNvOjJJsGyv2g2apGuNu6vtJJEYbPwJlClh220iJkggsbAE
	 AJVPxCsSElalc265nzM2ukvIapZ2Ad6e256F2w8Xx5/VTZQx9Qmfj09cCe//ubQLYXBHc
	 2heyIBlJvIQqxQ+G/FpGc0UrT7/HAywxcoGjmJZVRkQNtItcYXTGIRYNPKHqTM9QB/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6Wxg5ae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65700606A31F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 17:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6Wxg5ae
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490846;
	b=mWxWkzL7H8ChCvrEDHUqYLoANeX6IXyhsbwfW4r3kqc5CIzUR1asHp/S8BQFYt6uddS0
	 ex0dOTZsjzkd2ynPqrJkU+mb/oqaUfjjzZ9YyyZtqypDqdREajDjHt5ns5p2ID4jLyjFk
	 tHIkpn/l8677U8AjLedrKXWEdEc8wHPeErcjBT9Zge/Xm+LHC5IMZJGMpl1oM93NIOUfA
	 KsWkyCzj0t5AkivGeuI4sHY6MWzQHghO6nOVBNsZWKxDYEZNZdsBpWN0Mx1RaOKVGf71R
	 uwuMmGCb//5G+YBmJdB8+YI9e4/FllotGCI3n70du+ZeCZkqkTJKUcVIYjSdz9vtZYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FWpts5itAYRMZzejZjMs/igkitCxNCeMAYMv+nYSIIo=;
	b=OW2q2NVOptIoYSBw5wSaylLUH/LnmtgPG0yhizfvB2ASRRuQ4a6/MiD7PvhHaXelAk2s
	 3zHzlWeCYlcEhODtGiNUsGAR+vyRvcJKbNs8xe9PCpvdrB+nj5JW95K2qj2nipAEImtrj
	 szNmoQQXNUR8+taeYvRXHoohyo5zhB36pDBV/vkJLsX30sa2TWZvjkc4h8/JjggtqAVJs
	 zOmlRDRK9vtST9A5OsWfoHfcGFh1lBJ+gKlSZsQHQsPsP4nG/KFZE9PdWirphxL/H0bSY
	 8v3yTOZAOKyE75o2+LF//Zt03ZJ8Y0yZ+DvZMpXCxItpf9DH0+3IkMLAK8O92/ppiKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0FB0D1F00A12;
	Sat,  5 Dec 2026 17:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490846;
	bh=FWpts5itAYRMZzejZjMs/igkitCxNCeMAYMv+nYSIIo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P6Wxg5aeojDPl0UVNt8gD3IUZDONU0gZ1rjg8RsgAJvkfr1M3nPviwjej3wFfsAr6
	 os4NuXqIUkHr8h9bO+yEIaJWiBujw0UWtHjsymnn7q3RxtpYnYQepSRIWogTDWJf3B
	 lGLiAYfpWk38LcPGo1F2SslccvUO0y0U+ZcP/ISaWuEOQSm0gJB5rucTWzYvCby/eU
	 UF7lEalKIWbRvBHe1YElI9Hcbxofx+kTHvg52y5hX/hob9bBeHvOMBHb+BMz0IUVFh
	 WPZQwzwr7a/HaSa67OAf+36dv1rOfVzCrmOUQ64NNQMB3oAy7Lpkix+VSma6U3/Wne
	 X9yBoM0UAiq1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94727503E5;
	Sat,  5 Dec 2026 17:14:04 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:14:05 +0800
Subject: [PATCH v4 3/3] ALSA: oxfw: bound the stream format entries to the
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
Message-Id: <20261206-firewire-avc-bounds-v4-3-d90e91e0088e@gmail.com>
References: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
In-Reply-To: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490842; l=4913;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=SNCRGVF9gq/hUwwnlk0kEFgmLBlVGZBEPLIM90cTVS0=;
 b=ujygPlVA+Q3kB9M4vwd1CzLFopXQQWoN009Ig2v3HXDN8Ir/X1fu26MFmtcMqA26tZdf0HgI3
 uauc9iQrpcABEA0xN616pRk261V+70ZQZnBCgEogp/9QgKQWWauksuL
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

Split the parser in two. check_and_parse_format() keeps the format
checks and returns -EIO when the entries do not fit into the response.
It parses each response from the unit, at discovery and in
snd_oxfw_stream_get_current_formation(). snd_oxfw_stream_parse_format()
only parses the cached formats, which passed these checks.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 5cd1d3f47a63 ("ALSA: oxfw: Change the way to make PCM rules/constraints")
Fixes: 3c96101f1900 ("ALSA: oxfw: Add proc interface for debugging purpose")
Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v4: Split the parser. This patch replaces patches 3 and 4 of v3.
snd_oxfw_stream_get_current_formation() still checks each new response
it reads from the unit, now with the length check too.
---
 sound/firewire/oxfw/oxfw-stream.c | 47 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 5e36d7153a7b..cc61ad1ee307 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -484,6 +484,9 @@ void snd_oxfw_stream_update_duplex(struct snd_oxfw *oxfw)
 	}
 }
 
+static int check_and_parse_format(const u8 *format, unsigned int len,
+				  struct snd_oxfw_stream_formation *formation);
+
 int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 				enum avc_general_plug_dir dir,
 				struct snd_oxfw_stream_formation *formation)
@@ -504,7 +507,7 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 			if (len < 3)
 				err = -EIO;
 			else
-				err = snd_oxfw_stream_parse_format(format, formation);
+				err = check_and_parse_format(format, len, formation);
 		}
 
 		kfree(format);
@@ -548,8 +551,8 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
  * in AV/C Stream Format Information Specification 1.1 (Apr 2005, 1394TA)
  * Also 'Clause 12 AM824 sequence adaption layers' in IEC 61883-6:2005
  */
-int snd_oxfw_stream_parse_format(const u8 *format,
-				 struct snd_oxfw_stream_formation *formation)
+static int check_and_parse_format(const u8 *format, unsigned int len,
+				  struct snd_oxfw_stream_formation *formation)
 {
 	unsigned int i, e, channels, type;
 
@@ -563,6 +566,10 @@ int snd_oxfw_stream_parse_format(const u8 *format,
 	if ((format[0] != 0x90) || (format[1] != 0x40))
 		return -ENXIO;
 
+	/* The entries should be within the response. */
+	if (len < 5 || len < 5 + format[4] * 2)
+		return -EIO;
+
 	/* check the sampling rate */
 	for (i = 0; i < ARRAY_SIZE(avc_stream_rate_table); i++) {
 		if (format[2] == avc_stream_rate_table[i])
@@ -624,6 +631,36 @@ int snd_oxfw_stream_parse_format(const u8 *format,
 	return 0;
 }
 
+/* The cached formats were checked by check_and_parse_format(). */
+int snd_oxfw_stream_parse_format(const u8 *format,
+				 struct snd_oxfw_stream_formation *formation)
+{
+	unsigned int i, e, channels, type;
+
+	memset(formation, 0, sizeof(struct snd_oxfw_stream_formation));
+
+	for (i = 0; i < ARRAY_SIZE(avc_stream_rate_table); i++) {
+		if (format[2] == avc_stream_rate_table[i])
+			break;
+	}
+	if (i == ARRAY_SIZE(avc_stream_rate_table))
+		return -ENXIO;
+
+	formation->rate = oxfw_rate_table[i];
+
+	for (e = 0; e < format[4]; e++) {
+		channels = format[5 + e * 2];
+		type = format[6 + e * 2];
+
+		if (type == 0x00 || type == 0x06)
+			formation->pcm += channels;
+		else if (type == 0x0d)
+			formation->midi = channels;
+	}
+
+	return 0;
+}
+
 static int
 assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
 		      unsigned int pid, u8 *buf, unsigned int *len,
@@ -664,7 +701,7 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
 
 	/* parse and set stream format */
 	eid = 0;
-	err = snd_oxfw_stream_parse_format(buf, &formation);
+	err = check_and_parse_format(buf, *len, &formation);
 	if (err < 0)
 		goto end;
 
@@ -746,7 +783,7 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
 		}
 
 		/* parse and set stream format */
-		err = snd_oxfw_stream_parse_format(buf, &dummy);
+		err = check_and_parse_format(buf, len, &dummy);
 		if (err < 0)
 			break;
 

-- 
2.34.1


