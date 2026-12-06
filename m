Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796583172;
	b=dSPkeNLWyo3vjjDzSWCGkyNKXrzMztE7v36Ntq5rKalnXd/TVezzV3xz6FNmUCMP8Ipn
	 ptFWFgfXwTQjHtycuwPjI5JNxmJ/64AKFytQh2jA0MaNpZPAfEZyBv9wtZUofO68PLABM
	 sZcF7WuxsK6oqxNFcJntrG5BKHrWUq/LcB8gzbKV777Nn4B8GsnY+8cHGdi0GZ18R/rIZ
	 wfaL//NIRcElmkh7gCnL/HGDIHNenrN8B/E05wmcf2w16wjh7q67kZMuFQpuO4zSHZFIa
	 115JsCBAdB8wWvEz4WGkSPli/zSHnXturYKMHZkUEgtSqiJ33OARk6myu53croQYcXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LtTSxqt38HhHWmooEB6ob8XUyxt1L6dF+EWIELDc4NQ=;
	b=MQCOJvya1r6X5expA1qSO1IK9KNg+t+1cffKuZC+rRvfhiD7/Erbb6SO3hhjMB40AqX/
	 JkCWBvzeiw/hQ/1zphBQBcS0duBAF+t3eodFbNem1U7BWHMuupr61103q5YDQyGgza+vA
	 pZBL+Yn6cOkvq6gk4m+kHrTXtJX6Sa21RHQeceUJYi2XC9Zv+R3d7s43KQSFfAMUKIUP6
	 JDnm1ky3CTxda5HlACh5Kq0I/I4VqOQEZyYHwEKTE9Q7Z+tySJzOcGrVexmJdlXTIRyCw
	 AwGliuwGP6akSsb36j5deJpHLtGCm7T3MDCJGHgi2UBZdEOWweVWOIDtS5sWvCWosFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f02syzmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FB0606A31F;
	Sun,  6 Dec 2026 18:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f02syzmJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796583172;
	b=pUjDZ5B+EBxnY0nhw8y19FgAj2CzSmjfk51ZE24lolYXujFk5ob32SkEaaXQ3yb8Luy5
	 TPdSuHxIFckBvpOKapNF3To899YhBN2U7/o7NQ7eOjTZ8rWq2R8o/LUWjb2gljiYxr8et
	 0F203eI11+5KCUxBAB7Wc+v+DjRQETOAIdfjrdycNWxb/mJExY8rnGvcfaRzgzsWx7IvD
	 ZVEKQezyLT3UNQWFRZR3V80OZ4XhZ8Jzn8JjO4Of8+l4EdLyb2CFRENqm//0h2/849K+0
	 a61QN0E5CRQJhvG9GyPQREeScYfOdJTQiL7LxL5B5Yudbj0MI8E/xeZInp1Lnq2FaWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LtTSxqt38HhHWmooEB6ob8XUyxt1L6dF+EWIELDc4NQ=;
	b=RCK1JsGuWA3AtKyI833YxCJRTH4ZorIC684XhDX7uged7g1B7tb4XIpeXLfibrteiwo7
	 JOwBQ+hhmKxvwa6VC8oCE2CeUTCEAvRKSbmaUWb1GuYdoV+zS4cpO7jB6P7Ix8fAyF4pF
	 TLHM3izL6Wp5Fka8R/UfRr+K7FFaDOmAcET7+7F44xdSwDdwmRm9+HRRSdZ+ntEPbyb/t
	 QKthOlANaP8cCix8rcaKSxX/OpFHl3WUAVGQd4Pmjz13Y6xtd6Ewq2Vwr9RXEwJbn96WO
	 uTYbrwwJtFXyu7oFsoAqHN9DwnW5oAzMfcvxvUw0KGx6cdBP4Ss6391xJlioESkIyJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D62491F0092B;
	Sun,  6 Dec 2026 18:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583172;
	bh=LtTSxqt38HhHWmooEB6ob8XUyxt1L6dF+EWIELDc4NQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f02syzmJh1M2mD28yyDcqNLoshtApJKo2igSIXlWJbJd7iZ5jU0dhki8xWQGbZ5UK
	 7std98BzyGEX8igrsL+joimZryHufaa596XEwZeem8zK83toxh9RYWEE27ZsezBPpM
	 uTIregPCpFXoAP5Q9ohNKFaf7SbMuk7klcsr09RdZWh+Wxl9P77ryFwGY5fGVG7eBk
	 ofjdzPVqTp8Iy2JdHSVwBBujGVdF7jlze0Y9aDdJI2AyDvPSUhGBsJIoaYfTyCAeNG
	 rW4yl8ET16pnRggZkbt0wbIL6225nZF0a7Cn1lCWlrOg3wML1Q4PMxCHygxv6rZ1/I
	 S3IB8oSnoxn/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 667D55083E;
	Sun,  6 Dec 2026 18:52:51 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 19:52:50 +0100
Subject: [PATCH] ASoC: qcom: audioreach: Fix payload_size in
 audioreach_shmem_set_media_format()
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
Message-Id: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAGvFWsC/yXMwQ6CMAwA0F8hPduELWaiv2I81K2wEmFkFaMS/
 t0Jx3d5CyhnYYVLtUDml6ikscAcKvCRxo5RQjHY2jpja4c0B0mZyUfUOPCAE30eiQKqfBk5mOb
 YGHc6UwvlmDK38t7+6223zvee/fOfwrr+AKWRcwGBAAAA
X-Change-ID: 20261206-audioreach-shmem-payload-size-ed18481679af
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796583171; l=2095;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=/8Wg//pqlEOHh47au4BhEwHoxxSnMWZCmcbdRdyvqPg=;
 b=pUXbLNxOB7cP9aX+cTIf3+Je0E5RX7/m1gXOWad88h4v4EuKxxukLpR04GZ+wt8/yYN0JUTbw
 xTljFBVhai4Cwggt0FVWDxdgMTJmaA82pUXX/Bsoo6/BkNlrTrxi2wj
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

In audioreach_shmem_set_media_format(), payload_size includes
APM_MODULE_PARAM_DATA_SIZE and 8-byte alignment padding from
APM_SHMEM_FMT_CFG_PSIZE(num_channels). While param_data->param_size
subtracts APM_MODULE_PARAM_DATA_SIZE, header->payload_size sets
payload_size - sizeof(*header), leaving APM_MODULE_PARAM_DATA_SIZE and
alignment padding in the inner media format length so it exceeds
param_data->param_size.

Compute header->payload_size with struct_size(cfg, channel_mapping,
num_channels) so it matches the exact PCM media format payload size.

Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Verified on Qualcomm SM8750 (OnePlus Pad 3) against C.28 ADSP AudioReach
PCM playback.

Tooling note: patch formatting, upstream linux-next verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).
---
 sound/soc/qcom/qdsp6/audioreach.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 5b5289bf6..d439e2ba3 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1278,12 +1278,12 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 
 	header = p;
 	if (mcfg->fmt == SND_AUDIOCODEC_PCM) {
-		header->data_format = DATA_FORMAT_FIXED_POINT;
-		header->fmt_id =  MEDIA_FMT_ID_PCM;
-		header->payload_size = payload_size - sizeof(*header);
-
 		p = p + sizeof(*header);
 		cfg = p;
+
+		header->data_format = DATA_FORMAT_FIXED_POINT;
+		header->fmt_id = MEDIA_FMT_ID_PCM;
+		header->payload_size = struct_size(cfg, channel_mapping, num_channels);
 		cfg->sample_rate = mcfg->sample_rate;
 		cfg->bit_width = mcfg->bit_width;
 		cfg->alignment = PCM_LSB_ALIGNED;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-audioreach-shmem-payload-size-ed18481679af

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


