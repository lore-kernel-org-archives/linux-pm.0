Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871004;
	b=YONRib1qIbALHpuReQUG5dl7fYC302+C+w19OevPtXqtsG0ID6phuSqPcqa2Sd3th4ms
	 NU3pdtPpI5yDO4dGNe+z5Dn+TeqyERY9ksBhlz5aIGfepS7iSPsGH5Sml/WeqJW5O4dQa
	 ZtooCTG5yq2kX8meLWd1oaVgaq++YWXSAhVTdkYZZTQ0AUzgsWmF2YHhZdbMc0u8g6kc7
	 EuE/eT/bN1UBgF3jW+gF/T2tJnuyK24OlCrgUBTpVFHiEj+fLax2EbSmEl1fvttIC0MpP
	 Kd8ff/1spdEBt7uJSX1D5cXoX3ssZJRsZqA9oiXE2AS3b8rMmMPlubPZqGFcjOxxtJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
	b=3dJFOG1PEUMB06ddfbFu2DkHncv2yGr5OfsAboIrR3/Qy10N8vCQSzUOFZv0ZL7XG66p
	 0HGtjp4CD5aYLpnaM1+k6dRBNLxMXUGND+IPGViL04svREK+9rOWtf7CPaPE3IFCKg/lO
	 mt2s3Q1cINtAphlAPEJF/S9MDcf8n18fsjC1GdzDGAlKwf3tmW4VzwBFPWjUKuPVFL/cC
	 iyWouFILtUOBq43obCp8UNtPLP6X7TEsURVqOO1Sa9qIgfA/Y7yaaBZtu9FCCScQDaOkX
	 9K27luumRXRwjwP4xFiC3EKrTtoIkV253DGuxCmSdaWfE5zKs2tp9Xq4aN/m294+VaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOMMibmj;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A61606A330
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 16:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A61606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOMMibmj
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1484226f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871003; x=1798475803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
        b=KOMMibmjRPc3G+Rsn6gPkxNMei5AAU7uNSCBa2WH/NnTzVNz0n8E0dshZo3Ot+3TdG
         l26gTtjiXqdGG55ySvXttv/pgqhQJBSv1oyzfMk9FTz/LIhLo+bxQVlqo5V0GFZzQAXE
         UCn48CY0P2ozuim4HhgIocg4VcFg7xVAuOJHyAr90ZKWIZjiMmxPEAWbQePUn8+Mnvfa
         wlN3Ux6Iqc1P1yElJDGuF+LEOCaNSuqXuMA/TluTTqBByFoJnTT5gt8Xyzosy5yXt8Lj
         Vc8e7oe8s+ytFLeHh1o6DGYfCm61c2KpUWYMcKEc/vzdp7iYD9k8enZv/15n7kBuxlwp
         5zRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871003; x=1798475803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
        b=YkAtmaZ8xuVemqCrgUqdV1+2SNdihtuoC/3BuPaPJSJUOBTN5Q3ZUBLCWlvUR7AqNd
         ALNze8+wvcAieQ94HVDycG2UnRIRjNM2pCGihF2Ju584rIP06dJ5+LUwddTvmbE7Xpu2
         gCHYqmth0jlFjIw7Rm3LvX9ojRGgI2ZTt1tFPJ76+MeFeVqMc1q99MXVTQrAsFQhmzNv
         6RONTFtdoD/g83L4UPeGY2XGRUudC7sO6XAk1EZxYtyhjqycwiKBGpqy/C1h6zrFHBl6
         ybGzbuB31Rw9XVMGcDRQKPMDCxzxzzqv6RQrGOgqY+MHkPq6VuOpqcNnKDMrtoi43Enq
         qhzg==
X-Gm-Message-State: AB4q+uE3ORja4dmwpZkjLm77WQnN4o7de6lSuejqIQbkXCk4NlMeTCDP
	rl8+6Z6ic27igdw1C0oUFJ4yD1zh5fGgJi7iQyQIj+1KO27INldWTY4O
X-Gm-Gg: AZFdTZc3JUS69ZjAw32jtw6S+5tKE91RF6dltYpQ0HE+r4mWvu5JL2MR8SDwZkRjAet
	K8N3O13aEFqNOY+5jvU3xj+kgJSEfyL+NkV5lvi0RwxkU2lUYXkTd3UnJM1q27D4fz3FHvEo7rh
	nAmsHgJ/41VZ8KiqTN7HGnzWSJrAnEtxLN6upVAnpocXDgvp0LzVHhJSpGnOl8QkZwq1go21fbu
	0HnWCt5tHTmCVUGeRoUvMS2W2nA6yb1kqxaCBYRo0QJXjqOI6opGXmW8+MPCPEvMWwBE/isaaQ9
	QtieH2xJiHenKPLW6B3fZ1d5adet74TsqLdOZNYSQtIKSXBHb36VLVpAav6j8Pt0gvNKnc3Tmpd
	lqeMdYkQCmCz0Vj77israZvpPi6kgIkFLCxJoAHMgD3bTB52Z3VPmAwwxiSIDDUlJxZvlB8cBC9
	IybD+nBK4TpIcd5nQAPxeiyR1Iq74kaShBP2fjAw4pQs9ncFFYHQt2fleIir9nR4qBP8zG+7ZyW
	I5uRIVjsoW0A98PoXv0DVuncdYija2flSxnllFs08ALKly9vA/D2/qmU3TLcJ9Ar7e4iePQrcLg
	PrmQTNuYM6PvVd6vYgEQUNpxhwf/V5H4YFFUqyum+tdfOZKbNEVVbgjYRr5HPeD4UD0GoXCQiP2
	w9qvw5E9OtKzL9PwL4yacFvS96tWV+OQ329xKWsbfflnFLf5w9kAb7HgbSKc=
X-Received: by 2002:a05:6000:4510:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4eee103c632mr9220216f8f.9.1797871002552;
        Mon, 21 Dec 2026 08:36:42 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:496d:f2a2:f82:e7fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm18892975f8f.40.2026.12.21.08.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:36:42 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: thermal: marvell,dove-thermal: Convert to DT schema
Date: Mon, 21 Dec 2026 18:38:57 +0200
Message-ID: <20261221163857.15774-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Convert the Marvell Dove thermal sensor binding from txt to
DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/thermal/dove-thermal.txt         | 18 ----------
 .../thermal/marvell,dove-thermal.yaml         | 34 +++++++++++++++++++
 2 files changed, 34 insertions(+), 18 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/thermal/dove-thermal.txt
 create mode 100644 Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/dove-thermal.txt b/Documentation/devicetree/bindings/thermal/dove-thermal.txt
deleted file mode 100644
index 6f474677d472..000000000000
--- a/Documentation/devicetree/bindings/thermal/dove-thermal.txt
+++ /dev/null
@@ -1,18 +0,0 @@
-* Dove Thermal
-
-This driver is for Dove SoCs which contain a thermal sensor.
-
-Required properties:
-- compatible : "marvell,dove-thermal"
-- reg : Address range of the thermal registers
-
-The reg properties should contain two ranges. The first is for the
-three Thermal Manager registers, while the second range contains the
-Thermal Diode Control Registers.
-
-Example:
-
-	thermal@10078 {
-		compatible = "marvell,dove-thermal";
-		reg = <0xd001c 0x0c>, <0xd005c 0x08>;
-	};
diff --git a/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml
new file mode 100644
index 000000000000..cefb698bcfa5
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml
@@ -0,0 +1,34 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/marvell,dove-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Dove Thermal sensor
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+description: Thermal sensor found in Marvell Dove SoCs.
+
+properties:
+  compatible:
+    const: marvell,dove-thermal
+
+  reg:
+    items:
+      - description: Thermal Manager Registers
+      - description: Thermal Diode Control Registers
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    thermal@d001c {
+      compatible = "marvell,dove-thermal";
+      reg = <0xd001c 0x0c>, <0xd005c 0x08>;
+    };
-- 
2.43.0

