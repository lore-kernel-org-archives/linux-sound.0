Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142493;
	b=WOwapgIA9FvtXid+xHS3xTB1z5vyXcOG1W0bGZ6J440AcBu/ApqbM3qBK1ufOKOp6Tzz
	 wzAVoWlDnT+eyo1rUNe730878+RL0tTU3N1AOWwuRFR9CR+u+eo+SPRDcVK0p83ENX4VN
	 fles6Bpj4Mndz/U3O4mj9DcrlZFsjWZyv1X/GGL7X2Q8dcJ2/xX0u4SWkoCu86rOsFDsA
	 rOGTv+YgYexXR7qr/XTJ81F8u3Jczg07cgm+iUZtONnOWq9QNQTzd16Xq7UUNYXhBJqYD
	 w94Wcx6tfzRAlV2vHVg81u+nbJM0jpYEI59TRSOpKKF4E4lexJGgxdICh2ykCF0RPGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142493;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AyJ//VL8eCJOBbiRu5IrFi7uHGkEngxJTYVcHf0NS24=;
	b=hcbbM9wA3Jjq1egvdwBaN5yXqmi5I8K0Q43b6dHaIdWBROXy3zqgHyKz3abDI95eriXE
	 ueZIN2d5i6bhr7bPG/x95f/OO3o282Met/J1YZ10fKUvML7EpDoQtbt2jg9tLoSV05cev
	 jcl0em0YcZHnQ6hSPGe5RTMEiXlURYrbApQVcttflKNpu+33OlWL+hb2acC1yeCBNPZxi
	 zcieCHoXmE1/cQMwOBLz4b4VVFOY1ocpwYfJ9CafBsVa55ugrTvQytF/TTJV1ZUAr5fq1
	 PgPGclq7Bttl/BSYRHR78aR+U4466nxBdxRoj6W77NhzEa01LF3zuX2d3F+1jnCihMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZ+gU8ZF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BB2606A696;
	Tue,  1 Dec 2026 16:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZ+gU8ZF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142492;
	b=pXnH73TCQE6H/2Qgw5w2v46tp/CExOFMi/5gP9vYJeD0rsCTeJNK+uGYpoXSJ5VjkM3L
	 pmo+MRpnh8/S+ZgUL1FzGzUO/dX8/2iMcm/RwXGFIE8LHB2nWzjOn6Dkm/viQNh7lWOMn
	 5y81QfoRTSaZKpdu4LrqiakdizXYkmjB6kZOQRr0cQWU9fqwPfNa5HBE/6D7XfL3IWXTZ
	 Tp15NNImAkUhj7+uvmhbQfnE+mQLDvtO3l957UuCRoZXbGNZX/TIrNh4VeF3zVtSFHAx8
	 lKEtzGgPMa8YdNSykuBgkVSlv7MbyWlp8lISXRgCrKsxFhTiZ4wdVJZ/ARiwTgKv7Vw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142492;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AyJ//VL8eCJOBbiRu5IrFi7uHGkEngxJTYVcHf0NS24=;
	b=Cf/qOJeCWugLpY2CajMyKWpTi4LGKVaBIy5F/nn4DVpT6PdqKwy+hDyrIueZ24oVyJfq
	 9M9yQ4EQhKc5GWN6zNFSLrSIvohznWIgWQZ18IYDELi+sNGg9uXNrNx3WTSY5ICJ096yR
	 FsxQAlnTp+N3ghGu+CodtefaHMZvFwjqZBtQWuNG00m1GDeZ8lYzYfPxSQ9OgeGdJYdNS
	 EHSDtdC9g+x7dD7yq2dq0x23gjZ0IooGmJkv8Iqy91uJBFk3AUrzbh7tz6CdgOEmmVTQ/
	 75sNGa0HpNeScAiXGw2RPbUheN7SD1GjTn+2esdokb6+G1gsYKFRzOEuP5LiTOnlB0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76E161F008A0;
	Tue,  1 Dec 2026 16:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142492;
	bh=AyJ//VL8eCJOBbiRu5IrFi7uHGkEngxJTYVcHf0NS24=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oZ+gU8ZFt4XJ+sKSjQwpg/HnrnOLJNvGmdMVkU5ANfGFyVymknyS8haFUenOJdzeP
	 aLSNdXqKs6lMI1W6qo2HiMRb/F9n/O4/wCoAtfL6BP+LnMxmg3oPBRh/4FnrJKgvek
	 iWnHusetapGXXQB/Pl01lGYscBQh40qFmuKli02cMFMsmD60Um2dbGGPVJ4a4yrLnN
	 ckM7frB93UybY+RtaF7qgAQh0cAIVjilIlhdC9bi0PrYV+T9H48TH5w5Ad3udX8AzV
	 DYkaR6JBNz7rVpmyaRdUgLl7NJ2xsFn2Lkiz/WyP9XLunq0sJl0e8hKRAifAS6s5Ql
	 yHucD/85Jqe2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFE934EEA4;
	Tue,  1 Dec 2026 16:28:06 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 17:28:07 +0100
Subject: [PATCH 2/2] soundwire: qcom: Balance runtime PM and hclk in remove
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
Message-Id: <20261201-qcom-soundwire-rebind-fixes-v1-2-6c31d05f15b3@pm.me>
References: <20261201-qcom-soundwire-rebind-fixes-v1-0-6c31d05f15b3@pm.me>
In-Reply-To: <20261201-qcom-soundwire-rebind-fixes-v1-0-6c31d05f15b3@pm.me>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142486; l=2283;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=vFnIMImDwwhFXgnOIGJO/ZhdbbPiqq28EVTStsN+4uI=;
 b=648TKg3m7JiBq7qXCGfBNiJRM//vrRAFd3aAYKtp41paKqqp+i0Mbl1WvWCG/F8BkOW2nxKWM
 EF9ohhKkGtcCQpAHRgWy41vrZX+mAMo/sikrre0bDObLkNw+XHJ0lJV
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

qcom_swrm_probe() enables runtime PM and autosuspend at the end of
probe, but qcom_swrm_remove() never disables runtime PM and
unconditionally disables and unprepares ctrl->hclk even when runtime
suspend has already released it.

When the controller unbinds and rebinds (on X1E80100 whenever the audio
DSP restarts, because the LPASS chain depends on clocks provided by the
DSP), the unbind warns that hclk is already disabled/unprepared, and the
second probe runs with runtime PM still enabled. sdw_bus_master_add()
then triggers swrm_runtime_resume() before the bus is initialized and
oopses with a NULL pointer dereference in sdw_bus_exit_clk_stop().

Disable runtime PM and autosuspend in qcom_swrm_remove(), release hclk
only if the device is not runtime-suspended, and mark the device
suspended. Tested on a Lenovo Yoga Slim 7x (X1E80100) across ADSP
reloads and five consecutive hibernation cycles.

Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 drivers/soundwire/qcom.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 6dde94e42..d3fd7ccad 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1789,9 +1789,22 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 static void qcom_swrm_remove(struct platform_device *pdev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
+	struct device *dev = &pdev->dev;
 
 	sdw_bus_master_delete(&ctrl->bus);
-	clk_disable_unprepare(ctrl->hclk);
+
+	/*
+	 * Balance pm_runtime_enable() in probe. Left enabled, the next probe
+	 * after an unbind (the audio DSP restarting unbinds the LPASS chain)
+	 * runtime-resumes the controller from sdw_bus_master_add() before its
+	 * bus is set up and oopses in sdw_bus_exit_clk_stop(). Runtime suspend
+	 * already released hclk, so release it here only if still active.
+	 */
+	pm_runtime_disable(dev);
+	pm_runtime_dont_use_autosuspend(dev);
+	if (!pm_runtime_status_suspended(dev))
+		clk_disable_unprepare(ctrl->hclk);
+	pm_runtime_set_suspended(dev);
 }
 
 static int __maybe_unused swrm_runtime_resume(struct device *dev)

-- 
2.56.0


