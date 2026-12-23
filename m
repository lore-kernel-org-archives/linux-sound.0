Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005889;
	b=Vs2mvEqCByoZV93DuTNqZR3ZQvOvhe80kTTMEtNB+NniZYpZsc36imOnDBtmqn+3Yn2z
	 4lSrJ42ZKgb97lTbVxxPy6OGmj5pYaVbskazKGIYuIKcGw9O19d0jtk50xAWr+Rh6RRt0
	 OZxPo5KIAXWOk3VkxqftmIVEgIHR1hm+Lv7JVlfgwcNrtkNj0XPqzQ2eP2CC5worUn60I
	 +W59g58iou5GEowjEpk6lXW9f0Ssg8NRv7Vbrzoa71TLRonkWagoVaXIIAG9ajM6bvVNr
	 CgI7IWOxOal1HtSk+w/HAS65nU+HY0TsL3ptCiA5RTtunP65qah8XAfo+Z6P7KdErig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
	b=nR36tslolA8dhvkD4jxo3nFp7KFfWXk9c/Galo0NgaCmKoNwOQ8tS4iXltNjJxaIJUQs
	 Z3IR5QOzDPnna8o3WbPd+CLvr1tB6hWZTKr5J/ChLpRflgoJVgqbiwk3Q1gxy6QDLf61S
	 aYFppJOQqKbLlg+B1TQj5f50JTJx5QiV9SEYMApHSNymEyBdQWbi3MumJAzZUdkah6A/F
	 8l5d9oWgfZ5Qz21biJZSsrQPrfD4XCP8HpMLnxuO5XwlgP4qjz0IptayQzmVnsmYsv0ep
	 s8uXKJkQjcJja0bf6k2fBU8ZaPOdFpDrHgmJkFNV+oaGtrVsriracgRaP/L9QP35SbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lfm94v5D;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA120606A333
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA120606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lfm94v5D
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-49429181ce9so879146fac.0
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 22:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005888; x=1798610688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
        b=Lfm94v5D2AInj+LWHl81w6tHWp3hF/llTD6pM2QPr5ukP7NHbShW4A+z/h5rmwWD9T
         YR0fYmEtqhmQVeIToFLdQOeipNXYwLEQVHaOgEme9TRh8W9mi57RcmjEqOXWQpAyNSVm
         YIBygbGAtBVwmX92P5tIbm/olPJBZQO4rh8+tYVHc9MsV/re2VbVx9U4eROSzZ3H+i9C
         YnAAGA+A1zoGpXvJs4kABF7UHIxNzOErua+R9tOUMyxyok2Ft5Or3PZTM8JosMpV5z55
         ezhBAEHA/Z2KGrzX9CG43EmOUK64uW1MNVW43mtkj2zs5LzicQ/mERNiFg5Dn7D22RIW
         zUkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005888; x=1798610688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
        b=YEiL1ZkA4YnKDTvk03x/61Cosxd7ZApi44HIgiXO7zNYTu505v1X5bLfYQ4iTevkqn
         36pa019zCvQtHmmTqi8nGIw+5d67VcXr9YfyOZa2r4GOboy8UMifWsM4bFK0edQTFE7g
         wiTqHDj/LhfpIuOfrrLN67XnqPAtNuMRG+CBx5wVT4TkXAKL4ycEhjPMl+VBzEsnKf3e
         /9R7jvyp3DwkOj6j5xnMZvsFs4F0QATXw1cu3JOACDAw6D941zm085/HRJxwRpsKLtPX
         /V9x0mq4CXUW6MfLBSlDEKvq3sGzlWOe3FDmTCuEdk0487YOm+teS6CsJBpPHdiwMsK7
         LK+w==
X-Forwarded-Encrypted: i=1; AL+hErEyp3mosqhnDc86Ubqlc4nduGgKI8iG+xNnqdneLhIf4P8rTejw0k6eyvxxrZGffyztaYHZOWJVIxeLuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTGawn/2UxKnHwxor4mYpc8y0HXT1PxWCJk2NX1qhN4XNKDxxp
	tfwwDQcW9JD7rQKPvl66gsQ0V3mOgQJGeQEyp2u1afBZUrPTYa44cRRW
X-Gm-Gg: AZFdTZezLzjbIAQtPNFEMXnD+xRfTxFSt1FSZY4zdohcjlhval0D2JQconybYYqFcUR
	U02jnyjUe6KWFcIR55pubsrESppBwKEYbhmjO7jx3g3tcltY5TqsVkBvt3he3r6xEVCwER0J25D
	ljHVLnJHAYhspL1Mlx+IsQuffL4PIBZmlWQOnXeAqPReuD3LZAHjO8ZmnaV26woJxrEVRnJLKzC
	DyeWJNtm2Wp4CzjkD1L/fhipMrv1kZNRIQL18YJexNmAcvJ9WwWy3M/BsDYgYtXYfm0NtWX/zMV
	9ElVID5yFVBq/62Iz5KYJwSKAEzp9/M2XLs6jbpb+V/3K3ENnW2VbluG9rWDB/y5TtqULQ4Rz8I
	Mbpukm2a0dPZg+WX0loey48i1oEw4mhtGHrg6nvXt3zF6Z8c0BXKDWwiVSbwhLtm2/hfWMjEjlA
	I6XNdfAV+r+QVT4OAetxfgwHdKwAJ0M8rvDgTKROeG+GnfZEdaY28J5t/u4dkgNuHDX9AUJz3b+
	dKtX8hyHDa+Aobvq5Go5hNH9KxBrU5QSwz0Zlq/0WfMEADBQcMtZpKSEnw4Maazpd+bCKZZS1IJ
	ItDN4PfWbm7rQK0/WC4OE7AaYfEO9pguZShJKwzDUvbZe9PpToeKMIAKr37K8rV2WjPUHO73vsf
	qg4zM+PvrUasiYBu2bNXoZa84qwiDr7NBd/raPJvhDnxzFkoMZ9FJ8BGt1+jRvRUiP8H7uO9s/C
	LrLqiYEwT+tJqBZUwUNblvoabIcdKWiTh4Zg==
X-Received: by 2002:a05:6808:5395:b0:586:be71:4deb with SMTP id 5614622812f47-589a2a29970mr4122287b6e.20.1798005887848;
        Tue, 22 Dec 2026 22:04:47 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:47 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/3] ALSA: hda: cix-ipbloq: Fix teardown and runtime PM
Date: Wed, 23 Dec 2026 06:04:18 +0000
Message-ID: <20261223060443.2802765-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On the CIX HDA controller, codecs can outlive the controller buffers,
and the probe and remove paths can leave runtime PM in the wrong
state. This series lets ALSA free the codecs first, rolls back the
clocks on reset errors, and keeps the controller powered until ALSA
teardown is complete.
---
An LLM helped write and run the tests.

Tested on this base with KASAN in a QEMU/KVM x86 guest. No Sky1 system
is available, so the driver was bound to the registers of QEMU's
intel-hda, with test-only changes to the register offset, the access
width and the interrupt setup.

- Unbind with a codec: 44 KASAN reports (use-after-free in
  snd_hdac_bus_send_cmd) before the series, none with it.
- Reset failures forced in probe: the clocks stay on before, not after.
- Probe without a codec: runtime PM stays enabled and the clocks on
  before, not after.
- 24 unbinds with only patches 1 and 2: 3 clock enables are left. With
  patch 3 there are none.

Built with W=1 on arm64 and x86-64 with CONFIG_PM=y and CONFIG_PM=n.
CONFIG_PM=n was otherwise only run in a userspace test with stubs.

Yuho Choi (3):
  ALSA: hda: cix-ipbloq: Free the codecs before the controller
  ALSA: hda: cix-ipbloq: Disable clocks when reset fails
  ALSA: hda: cix-ipbloq: Balance runtime PM on teardown

 sound/hda/controllers/cix-ipbloq.c | 62 +++++++++++++++++++++++-------
 1 file changed, 48 insertions(+), 14 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

