Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635591;
	b=2SfAgPxGTIerVyoOyjlHiPqJQh+Bmv8IXiHdu+bA1Q6CJ3Kk+v7byctHjsaMvsRv4rm7
	 CJE5uXVd4RI7XRgpY752L3jrJIAzr7xvbzIqYH9AzuathEpBF2P5Upj1gX8D1CACTq6xQ
	 1Ubo3U3lFMMvDnwYIDW+pH2UjCrytVxGEEFLwqvX5vtPrV3+IpAMihlhOAYo4dwuyoTwJ
	 xgJBpJgd25CYAn/yWaZNFMN0OoVU5rxeO3y7czSrDtDIrZDr5awIvKroMDw5o127LFl0l
	 5w6oBUBs2sV66+QNply1t0oh+E7tp1cK7djAn/eUxZwbH3LleqPFqqfV3R8jdN6bAsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635591;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Ct46shZ3o5FhLyRL06LWZrbptWoTJ8O3W09SUXRbz0=;
	b=PvQy+Ao0slcte2dCjC2eZvXyBoD5GhZAcRvijiZncRVIrMuOjzjS4KpvShl/uVIkURN0
	 iJwhPttYXK3sT4S8f5Pzl5oZ5GEzYAPkgQ524BRCdslrPVkgYVIcDtxWQyPAfPY/A5bgC
	 Lqc93tp1/Q8DRyLlBfdaZi0Wj7WU7tjbb7IIEC0KyxEHS5j0l2T8nrRaXCnrhBRlwkFA6
	 fVJikRFaAbWjbSok1zohXpWmOWxwOoo2RzJl13l5/HtbTKD33BJnUq6AjCRtlEYF3yv+t
	 ifjjfaeBJEf5fmxtsbtJNX5xWB0FpT6vnh+99KnqwqShmDjB9gDmdu6c8lDVww3fOXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1qTmjKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43561606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1qTmjKR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635590;
	b=V+J0Uq8qeRJCTQkEg/PzZK2Q9mrLrE+8CcbtRbvdzLdUge/yPa9KuCmC6mWoREtBDwzJ
	 zwV+gOITrsW/MJkOsddBTppHT+hAqzyZXjURN9vJBh86VWrVwWH8ofEO5ElLoL9eJKxH4
	 bWRHXl/ZHjA9BNlYSzEDCjWPSXWqbNiJjGb3/lLCMdZeF6U1PCI/b594oVtiofmcGyWp7
	 oQf/VfSzSVRIEif6ASgpTyWH+VYwyoc7HyvD4BIWYS66fe5FYJjxKFRHEm1WGiLWNE6fq
	 wEdDobPtcTufzYA3YFfLevplyvMMbG9rZQQnaLo6le/+9CE9kx706pUqHCR64UbeI3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635590;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Ct46shZ3o5FhLyRL06LWZrbptWoTJ8O3W09SUXRbz0=;
	b=GE4jnOq63owvoLTd8tE8bnmtPEcCaYRgfeZqcM5tyj8ZdMNm2w/F3Fc+kjeWgPfSJ0KH
	 JQNL3BZJRPUDZKxTqhCUpp6x3MbQjKJjUjaEfGObmJ4HC5G7GEqNlTknxLVQV/9u+RH1y
	 a4aMi5HLyghzjdwwEFmecfbcNtbr7fBpy3mMtmGbwioJGDfWfiuPFwTO6AXDaJ/DYkd8w
	 54uKjYHVpZiKNoLa4vhCah0A2Jukv8twU7K1Kpr6WJ2ut8xu3FixvNyTEt1RhWkCZ9m/+
	 98wexjEBXSDq4VdJG3TPi72OvzleMWWkFVISsSussPRPS7jDZz2hUkpdANs7KbqwyaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 60DA01F00936;
	Mon,  7 Dec 2026 09:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635590;
	bh=2Ct46shZ3o5FhLyRL06LWZrbptWoTJ8O3W09SUXRbz0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=N1qTmjKRKfBs10iUTS8MIVqSzQC0/jQlWIsjUdGAwmBNK2cOgDqXWKGByZCN+qMg+
	 Vq/UfzGY4F5wXdRT8dH/zKtU8yhli/TGr+6oxA5WSEOPDuRmWpIDb+TsDU6stTcdlu
	 uKNB03eoa9WYcQou9wVH/RUuL9CBaglpIKFSY/w+ygzSE5SaB0VOTqUaSNsXYXE6TB
	 t69um/T9I2F4y3Y8Ux5b59DaBpXMOpB0PjMa1Lh5Ou5QTvSQOfPeFRsc9iJksMdYmG
	 gg92H8jB0IdDp7umPyHGaXnI7/8AVErXuvaN42xm2ZcqzDfKRhRRfePmqhmsf9tPmB
	 ff/MtIZwOK1gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5CB250BF1;
	Mon,  7 Dec 2026 09:26:29 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:26:30 +0800
Subject: [PATCH] ALSA: usb-audio: qcom: Check all 16 bits of the card
 number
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
Message-Id: <20261207-qc-offload-card-num-v1-1-3bb12cfb21d8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMV7FmsC/22MywrCMBBFf6XM2oEk2Aj+irjIY8ZGNNFJK0Lpv
 5vo1uW5nHtWqCSJKhyHFYReqaaSG+jdAGFy+UKYYmMwylhtlMVnwMJ8Ky5icBIxL3ckPRJHtoe
 9GqE9H0Kc3t/q6fzjuvgrhbmnuuFdJfTicpj69C/aFdi2Dw5n6teiAAAA
X-Change-ID: 20261206-qc-offload-card-num-e15efdf67405
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635589; l=1649;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=XS4+48nbU6lo8mrEQ1vh64asy8j4Q/Ub0GP30jXUypw=;
 b=qM6WjO6hbvIPYompzl+ux2pjZXfgpWqJTkjvwg7Pg0pjJF2N7ooC9SkPLRYtSjGN79/wmSOFg
 zqyQ6qbDS/PBnQ5GaHa1PgOc99cMlFbSwv3eG6T+97MGq3YzvJ3HtTQ
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

handle_uaudio_stream_req() stores the card field of usb_token in the u8
pcm_card_num and checks only that copy against SNDRV_CARDS.
prepare_qmi_response() indexes uadev[] with all 16 bits of the field. A
card field of 256 or more whose low byte names an offload card passes
the check and indexes uadev[] past its end. An unprivileged local
process can send such a request over AF_QIPCRTR.

Make pcm_card_num a u16, so that the check covers all 16 bits.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness with AddressSanitizer and UBSan.
Not tested on hardware.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
I can send the harness privately on request.
---
 sound/usb/qcom/qc_audio_offload.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index b7e17b14feb3..6172899505d6 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1556,7 +1556,7 @@ static void handle_uaudio_stream_req(struct qmi_handle *handle,
 	int datainterval = -EINVAL;
 	int info_idx = -EINVAL;
 	struct intf_info *info;
-	u8 pcm_card_num;
+	u16 pcm_card_num;
 	u8 pcm_dev_num;
 	u8 direction;
 	int ret = 0;

---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261206-qc-offload-card-num-e15efdf67405

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


