Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556554;
	b=wpWE+MohTlZueHHDPLdvCv1Wa7ouU1agXhzxIA1M4l4ZQlKlmtOLZtAdfYEonS77LVEs
	 fQcIbl0SSI2Osp6B2S6xhb5KiK9f66eoI8Lxfm1eqvfWiwxrenYnG7XnVC1Y7g4+ZpnfX
	 qdP30zFkvcw8yJ/JMxULGSTMwYwv/szZQaZU4Q/s+mdJIu8G9BA4PE+tu5Vp2z9Ku/JTC
	 t5pcfOT4EgMzaKCD6Xu1CXxyB0eAIhTOn7KPMy7d3brK8cHOSg+s2QGNGy8GsNRUD3MYX
	 rUPfGkJ4N8c7PpyrXB+9fX5WldbMn7Z+deWLBQzq9c79ZWLf10YE4a4FyVbvcXyE79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
	b=YLogMX9ToVRSFZDcZuEgg/6rP//6LdQmAvDtw2TxSVw2FeZDqH4cNrfbOaoDAZgxIbZX
	 V6t14A6ZitXRhKGj9D7A2Z3AcARG2yiJxRQeCKbbJKQKF8ktu3We6EPxQ0IIegs5ANvG4
	 gBYAEhsddGBmqCIFlRRR8671XKvhHjkR4EyjvF7obm09bDeAip2rUlGZ6sgKjcq9fKBt/
	 sFHXRwjqBx06SSa1j1Q1v83h/hwlll7bEXzQBohueiqLdTHGTgjtUreLxz8Me/tsLu8Wg
	 oJblrAR9E7Mjv6LUL5iscoA2134YdUkzXKJa60OAlkcRBOgbVIcKXu33XYLxNdETVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93819606A687
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 01:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93819606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3534351eec.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 17:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556552; x=1798161352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=bpQE+kp7IfvHaSzevaRZqDrbzUYbeRQNS34Rg/9krndRYKu4geqkPqrIa44sef62Ig
         RX7Eu55Vm4DR8VOVZcYCVDTfdZkuAxfLYD3bVArkVtrlDLkfAETZ2gYUMw3iEB03dBS1
         475VKmbHreljWBDuKbpC+6TUVLXMeFMkQo7RYjPPIiQYqAaiJcALNXyjdNVF1IqxC9g/
         IBeWx5PqLI7jBbNS/pFR5GLFppVqBA80kb6dA9MZSOtLMX78rr0zsJFvX3DlQiYQdtwV
         yyhks8Hf9WSKvrg5ENP7QAjolH/6XKcN2v3BZVdHi6/iGmdi1jg8TCUG6NTuOtYI0hS0
         6/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556552; x=1798161352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=dQtdw5r0OKLquZ7smBwhmJo2akhaUeIX1RfnTOnEtz88bfcrnIVJL1yfLwNxyMJFsj
         t9xPMWSbONmS6jGn3hkiwOktXJ+FOBJ9cwHk8L+ur/tWhCS/RN8tCSWaQL01aXUX/4ZV
         P5h22ND9VoGBOJ9jvqSR/h+FZ2xldCTMIsX6hOL5FVHh4DLRAt4A6af6GyN1zhq7M3YQ
         rdSb2EQLsApq2pzPysSJ1j2spPd6ladDUSvKbNJvZvqgrAIL+nQyOkSt712r4/2z/4++
         wKX1zeCA9J9a9NrqoEUwSDDzR5Wtbaq0Q6B6tyTe4Nb0DTDh8oSvCsgEuZb8HAAtWwwB
         FsVQ==
X-Forwarded-Encrypted: i=1; AL+hErHJnHYj+z5Nk+ZIO0PI3qLlxOJoJwIp+mH65KissxB7P/limwOb4Tq5fBYOcFlD/yp8315p5ZZP4iJOUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWESid/Y+6qd4x+Dw/tXYlTB7I4rcT+Y5BKJTf9P8eQO/7fsCG
	s/ViTuHeP4/pqye2t0nILessvwY10zj1wQgp2fGirfsqX6etC8pM70bj
X-Gm-Gg: AZFdTZc1b+nlgoJ8PwVORAKB7ajjqa5kEoyUecVnqUte1sNavh9iH5ZHi4Ae8noWQR7
	9xyTIhpXFbYLWPBm/mgO1Ji75EHKMBrOLzCCt/1ptKqHvxihWK8sFZr4GJGcv2K7N/GokDjkob9
	614QfKjiotyyA0opV0qg4k/xabQUFE+qiMfYGRoW8AEQuTn/n+dv4XePAYsDDbPzv3V1WV6JfYf
	XjqhqRSE0ncPoWzUUOoU3fyUdAH7gicannb9jidwXMrmaUYdxof9ui81t9sWNitQpZrMh6sgTi8
	jkMIaVoxEukXj/OvIweKhBt0/pXOr5KcB9XE3CM+QeDqSDpuK4pWrnD2NjdmAa+n/N2rSPs4CoZ
	fIZGBGqfaVz0TOHwgSedK5J6oOjWx6YBVVbrNrhk6ibPHGqqA2UXjGwVrPM4vsSaFo9O6vvcSdF
	LegGLzKv640A8DmXSRUmn87LPQidO+3WdWrXCABtSG53E6LrwmdhTgv+OiA/UfTTtT1cWYmY6wz
	MMfhhbJCXlgyopqxVR9K2j0WmGKytEu8wF/azqTYftL+Sa2BTxgBLVH3FQS6UEENcARp6i7DVGX
	Up+ouz5SBde7H9IyG0GNKqOaDGrw/XjVDL/Ew+HIU7SKuyJFCcN7Bt1Ha8CShC1QjLlhzidsJdT
	YLE14EMlpfR/llJdqfR7BotKknb+kGJQUwaIkw1pQv6uDxAN3aLsx04ufay+/mG5mj86elxSjvJ
	lr5am8h40=
X-Received: by 2002:a05:7300:a583:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38a72635569mr4295229eec.26.1797556551696;
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 2/2] selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:15 +0900
Message-ID: <20261218011515.3088155-3-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218011515.3088155-1-sammiee5311@gmail.com>
References: <20261218011515.3088155-1-sammiee5311@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit ad28d2f607d1 ("ALSA: pcm: Serialize and check HW_REFINE ioctls")
made HW_REFINE fail with -EBADFD while the buffer is mapped. PulseAudio
queries the formats after it sets up an mmap stream, so it failed to
create its sinks and sources. Commit f14f5be3c9e1 ("ALSA: pcm: Allow
HW_REFINE queries with mapped buffers") fixed it.

Add a test that sets up a playback stream with mmap access and then
queries the parameters. Reverting the fix makes it fail with -EBADFD.
The test skips when the driver doesn't support mmap.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/alsa/test-pcmtest-driver.c b/tools/testing/selftests/alsa/test-pcmtest-driver.c
index 3bd6f75ac6f62..fd0a1c3eb3603 100644
--- a/tools/testing/selftests/alsa/test-pcmtest-driver.c
+++ b/tools/testing/selftests/alsa/test-pcmtest-driver.c
@@ -501,4 +501,29 @@ TEST_F(pcmtest, trigger_err) {
 	snd_pcm_close(handle);
 }
 
+/*
+ * Here we query the parameters of a stream whose buffer is mapped, as PulseAudio does after it
+ * sets up an mmap stream. The query doesn't change the buffer, so it must not fail.
+ */
+TEST_F(pcmtest, mmap_hw_refine) {
+	snd_pcm_t *handle;
+	char pcm_name[32];
+
+	snd_pcm_hw_params_alloca(&self->hwparams);
+	sprintf(pcm_name, "hw:%d,0,0", self->card);
+	ASSERT_EQ(snd_pcm_open(&handle, pcm_name, SND_PCM_STREAM_PLAYBACK, 0), 0);
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	if (snd_pcm_hw_params_test_access(handle, self->hwparams,
+					  SND_PCM_ACCESS_MMAP_INTERLEAVED)) {
+		snd_pcm_close(handle);
+		SKIP(return, "The driver doesn't support mmap");
+	}
+	ASSERT_EQ(snd_pcm_set_params(handle, self->params.format, SND_PCM_ACCESS_MMAP_INTERLEAVED,
+				     self->params.channels, self->params.rate, 0, 500000), 0);
+	ASSERT_EQ(snd_pcm_state(handle), SND_PCM_STATE_PREPARED);
+
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	snd_pcm_close(handle);
+}
+
 TEST_HARNESS_MAIN
-- 
2.43.0

