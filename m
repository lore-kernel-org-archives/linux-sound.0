Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349674;
	b=nu+Tqm5XPTgkyQnzoxtUUEqB6NBORZhMpqHVRh5H1mjFKqmMCB4ULKsnclQsfob0HRTi
	 +l8dMStGHhYFoGhBC72JclmintdZZDjUxIL9SvD4N1CTveIgsoHQwcwxa2XGZq6KnAuB3
	 xJdsLleO2jkzC/MST3T6FmSh/LvUr/fosPHdp39FZTQZJCDlrvE1ugJAwYepGZI3cOQE4
	 jzLvKI5jJsslOYKyjsQLFYy+zivpKVF2pt6tkgzxL+TiMBXkUfEIQsJ6CKrufpvYwMi7+
	 N7G3cVJpYiKNqNms+m6roAR3gY2DsrjSqIHxjz+8RK79nhsc+LdRe+Fx1pS4WRUtAFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349674;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AHk0E1t7++oLkj0He5AY396nz+3LVf8e2CQnYBqzLdM=;
	b=QUjhtnQxUJ/Wl14Z3R6LHZTmEYXx9xeVSP8duyp+ebSSh/Y36aUl7UPBEb10PbYObpkN
	 +Yfrva6pOqcHf8eSJHP5IM0giCqyYb9KqQh3f6H4is0NCvyWTlkt+EHGw8oyYbnq5q8p4
	 K+8oN35rNpYO3F/xqENBwzt/WfS7EBUcNwMqaUFOgUuSbgBfNgwMANuXCEKgBE5VE8uTL
	 uYiIGIDGBl9EBdKCNQDily+CgdJsId0lKEv9Rp9ylCiwtpvUrgMl7WVfGp0Dlb1JRDR8t
	 WFaIIHPR5VRShb9ws81lrqxm8Adb6FiVhohkRVRvEcICoxfTEONS35QKYoj6aY3Q6IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkgOWGOP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37156606A32F;
	Fri,  4 Dec 2026 02:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkgOWGOP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796349673;
	b=yZEE8nGQ3/V3igNDxmPLjUTEeMaES2KXwmAOWd2Dl3kd+aQEYODtoMMqCCAiYu99i2T5
	 oBzdYxBanXM9l5cf0gexlhzO6Y5Ue3tAUtkSGp83mKNVmjHKxbyMX/uDXqBJibDdhrz1L
	 4qEZGvUCgs7hlnmyUKuFsT9svPHcfXXZD37j3zFQS/ANILsDwUJscuYb+woufILUMawYT
	 1oTD0Ybx7NZ1U+eEug4ApFpJyuN2dFU5OU2t+YE6JJ+AY9EmLN+5T74IJtZnTiBFD+2U/
	 GC08D5ro/k57pN0n7yGymgRrRVk8mjEkWgI3kQtSLUPv43i03is1k/WRR2+2XMmswBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796349673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AHk0E1t7++oLkj0He5AY396nz+3LVf8e2CQnYBqzLdM=;
	b=HjIwYdi5opvieslT2HfmgBRuveSM9slU81txR0/0p7ohhdDDetvKiqZVGS4RvLmtO85K
	 Eu4LZSJQzwvIElHrqfnHriOwsq5Wh3N0qaarh2s8R0bLcZlHG9HA6I4ApD+a4v11dF0zl
	 pLv5wbSO0qXrPSaBRnYiHdYj+XzjuRrLfndnEzDcRhVs6quWtYJM1MyR5zl45vH2mUnca
	 MxKHoj9UkRWdi2OisTzTFucS2jIK3OJk9vqB8WJMac0V8Hkj1ShsI2j4Oa+9683/3uC9j
	 XZ8HuxJGQZjz117PfRvSYCXXu/4kaCFyY5cJqYSAZrnbB/IoF3OGua288j9q2CFkACA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5FC571F000CE;
	Fri,  4 Dec 2026 02:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349673;
	bh=AHk0E1t7++oLkj0He5AY396nz+3LVf8e2CQnYBqzLdM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lkgOWGOPZy19Wqo5VLX1HtSSwP1oO1wuBUHo95O5ax8H+ZXgbcLa+HTSJNxX35JWN
	 cylOwuCu+ntYfp5+xbS6l25myjhOTIf/tvzJs+L8XAf2ndS0s8yYpx9fVAEQ5Yd7Fu
	 dKvSmphnbo1zIiTv+6EM+qsOTn+sN88cikfr/7p4Q3OxmwoKJDDbHmSLSsAwCC+MHw
	 jxb2a9wS1zm6fzAtpcaUh0tNgQxVxIe6NDJNjqk/qZIteYbIw9WhhXmAEuOLrNzL9D
	 VhULQqvE68VQ47YgPDCYVERPHzuptnVN6d8rMgEDleU7bKCBwCGxNo3MYEDWuKN+5F
	 p3JYoBiQ7q8/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DFD5B421FD;
	Fri,  4 Dec 2026 02:01:12 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 23:01:11 -0300
Subject: [PATCH 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the SDM630's
 controller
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
Message-Id: <20261203-sdm630-slimbus-v1-1-deea19192b3e@gmail.com>
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
In-Reply-To: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796349672; l=1167;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=kiQv7BxmsQU+3/H7COhy3m6bKoDO3iBKU5r3AgoNU8k=;
 b=jg9YvLu1gPPsXIzYfNPxgHbl8QtqAQJJtecFh8MmF716+bt0zTJn1y3tNyPkHHuVPJEH+kPdx
 x4BWQEne0NhDRNhBoRTkwlwXrWq8kKmHGEgoES/E4/ejcW4Xo3FQWnP
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

The SLIMbus controller of the SDM630 reports version 2.0.0 in its
version register. Add a compatible for it, with v2.1.0, the nearest
version the binding has, as the fallback.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
index 27a92b79c724..4dd479bd762d 100644
--- a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
+++ b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
@@ -18,9 +18,13 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,slim-ngd-v1.5.0        # for MSM8996
-      - qcom,slim-ngd-v2.1.0        # for SDM845
+    oneOf:
+      - enum:
+          - qcom,slim-ngd-v1.5.0        # for MSM8996
+          - qcom,slim-ngd-v2.1.0        # for SDM845
+      - items:
+          - const: qcom,slim-ngd-v2.0.0 # for SDM630
+          - const: qcom,slim-ngd-v2.1.0
 
   reg:
     maxItems: 1

-- 
2.56.1


