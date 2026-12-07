Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660546;
	b=rs1l5DRubMr8gNc8g6r7etFzDX0mYlOaM53mHgSLuuosPMk5oqtOScSdoUriAB3WRCsm
	 /eruBVJZM7NZxmNEx+JJZ9uBd2dX8Xk1Q4EHgdKNjy5zvMX0TDVykyRHttXJVthJqdgck
	 vDNUeoeiiOmB86mldZq7w4+5s74QgZUplURSL6pDwfzEvtuwX81sPefqXwzruIbUZdY1t
	 4frRovQ5OYP/o86dwiZcxHQB4zeyvoWy+irMQwPcKv0yc8k0NXdrY/xL0uVTXqHYFIQ4r
	 CBX28xRMv3lSn3jTaqY+6tweUUrwmvL5LgzQFSSw6PzK2zFozONdJSnO6PRzxnE6IkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660546;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e4QLIYBfQeDCNjAjsZ7GVKU7UaEISByrzF4G7gRBnFI=;
	b=r1SmLrt0VHnHl9Qu/XUF1Xg6rQoahK83eeyrjTq1+HKzzRQCaJiKhyFHEy7Rt82cRClD
	 yCDQIYRh+9oGuDSc+tGmSodohu3w94nBwpp9ND6y8Jzf3zrG86RAbNTcYHdcstD5Xk4w7
	 ak1fda0Rx9c7AI31oNJ3+FAY2znhpnFDmWVnK0ba5Ww7iSkWLGrD2Nt8Zsrx/P8rf0ADN
	 65JFceO1JD7OUrZNrYW4YvFgqoG5gWnqFTs/JudfFj8z6VbJTwm00033b2mgYxqF4O2ep
	 UZxe5OxEeeytZuHM1H4ibP5e/uaCVyx5t87xkvCqy+PvS4ML1y0o1nzxuWe1IYx9iVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P31INz4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AC1606A31F;
	Mon,  7 Dec 2026 16:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P31INz4o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796660545;
	b=0qrg14hY8uAfLtGKl/IxL9WKqtpTIOljvkeKsV4Fmc3fLG4SZHVoxlUSrlVupV23ZgyZ
	 2zWQf3D7m86lhbtkU5cfqqdVeRgscRkJoZuJaEt/8ODlcWmdOvqnabxLLoDo9teA1+Aed
	 CmiYrwiAesog8X13eY34L3WAfxLzpgYV3HDEhAuwQaEtjRpvPBxfzdDxmoISRa1/Ee65m
	 2yRwy4lVV2MNx6XCZZvdsFKT309tuYebtohAuofqzwwVhpNqsF34lvT0mYLM3GLGweY1N
	 CMWXnbjq3oK/GQFbxWyuOKG6Hs8djQ8dVyWsekajCikr/V7HS6mTru9FXX/tjofAHUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660545;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e4QLIYBfQeDCNjAjsZ7GVKU7UaEISByrzF4G7gRBnFI=;
	b=gQ5wKo1s5qcFE6Oi1JNspT/oKJeSn5kslfzNVcnEoN6BvLwYmrQDBS4fZxpXQrMdWXct
	 dX8aA6PPU6vonFonJ7Vm2Npb2eJVJDLPr/ciXYZnyxz3ECbtopMH+V8kfh8Uih7h4ZqVY
	 UzPy92nuUBl/zu1elir8BSNoQNMJFsdiKF0AJrDn6KO57jag8JaCnacvH7zNS4nabVwVa
	 f+yfjIXLZ7daPkmzCneeQFJ1FNoYOYG1dghn0ofcW75pNTJ1W5hsjcXgeySZ06HLBaHsk
	 PKRR0D3xD81vpLclpr+SqylcATeWjkNCgLTzgNQ2B77PNX1QZkNIMrYhW1n0a/8287w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 598D81F00936;
	Mon,  7 Dec 2026 16:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660545;
	bh=e4QLIYBfQeDCNjAjsZ7GVKU7UaEISByrzF4G7gRBnFI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=P31INz4oeK5opTvNWgQJOezI3Ff9Vmnzjwbeg/Ex/R4TLNz0eRCSmatC40crt81NI
	 zK1bJ+iKLAzr6QR+ZCyz2kbUtx93WhlmfR4QBMisKxUPdhmGDRuXcrum3OqA6OaX13
	 //bb6QpSwEP4TJXTWfRwYmko66NuZPVkv5av3AaZnIKo+n2P8+l2HrSEf//SKBtPh6
	 vwRk5wPQ24UUZ86fxHwvWlT+69RJ17DTxU0ae6gOi9mrHHTS+jYPlfGpNZ7YmZgKNj
	 iqI7f79BbyNwEDM56DOLhgUV9a0Q+n7dnLtURDPAB7cwJzmJ9Ju0oeHSU5HurFxORh
	 Dmr3Hciyjo+Iw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA2BD50DF5;
	Mon,  7 Dec 2026 16:22:24 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:22:09 +0100
Subject: [PATCH v2] ASoC: qcom: audioreach: Use the exact PCM media-format
 payload size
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
Message-Id: <20261207-audioreach-shmem-payload-size-v2-1-41cf1f5f6fd8@gmail.com>
X-B4-Tracking: v=1; b=H4sIADDdFmsC/42OvQ7CMAwGXwVlxohEKFAm3gN1cFKXGJGmituKH
 /XdaWBhZPNZp9P3UkKZSdRx9VKZJhZO3QJmvVI+YHch4GZhZbbGarO1gGPDKRP6ABIiRejxcUv
 YgPCTgBp92B203VfYqqXRZ2r5/umf6y/L6K7khxIthkMhcBk7H8rrJz/2MixXhKIUNbAMKT8+W
 yddkv/OmjRoqNDqdmepcs6cLhH5tvEpqnqe5zdwngmaBwEAAA==
X-Change-ID: 20261206-audioreach-shmem-payload-size-ed18481679af
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796660544; l=2021;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=ndGIZGJ3dGrrfPnDdajR59e1Q2MYgQBd6/jG6SVKrlo=;
 b=P84R+gjH13HuNDngVTlHw7z7ONCB/cOE8+qN/YlRTUYdOo3uUf6UAV2F4HmI3GeDXuXqMZl8+
 uhmaz3Kyv64BGFxLsC3yFUj93a005HgtM5Cl/d16ElKaFZSpR+D0Ukt
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

The shared-memory PCM media-format header derives its payload size
from the aligned outer parameter. This includes the parameter header
and alignment padding in the reported PCM payload length.

Use struct_size() to count the PCM structure and channel map.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Verified on Qualcomm SM8750 (OnePlus Pad 3) against C.28 ADSP AudioReach
PCM playback.

Tooling note: patch formatting, upstream linux-next verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).
---
Changes in v2:
- Drop the Fixes tag and add the Reviewed-by tag.
- Clarify how the PCM media-format payload length is calculated.
- Link to v1: https://patch.msgid.link/20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com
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


