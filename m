Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545532;
	b=W2sOy+YaSC1FRjAwcF3WC5FRBu5Ul8gonkohw4HfnM3TJMzR5LLZ5o+T9YLZjY7Ihhe7
	 eqPdgf+eKoodD4Hd7aNsKPsEk9hzuVtPIayOUWZO4amq28X5lp8vmqMLms7SaBjtfH4Nu
	 fjqEdx6XnYHp0UD6TdxmS8K2qI9l2kiVbyRVdfXFVp66g9/aIl5ET7R5D2MgXb+DqOQWJ
	 KgVvVeekJIyhi74b6/4vkkEKzSTapLemUr++f4me97faxVe4c14JBXwqDX2DRreYVqLIm
	 7e8qLIdqncDVfcq63JG6IE9z9aL57BSYZXNBB1qQ9WyZmmazw533zMwTPkv7w6YlJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
	b=dPhhezI+dkb+nCy8f88KIuo5m26IPFiAWSjrqZEAqbQaFjYt0tJ0Lj/iZ8Bf07K9pet9
	 IFPJ+o9HP3QJOjOWYAGpFlYMO7Vt1RyESBfudXiX28+BQnyQBmBc2hZYJRHT6GorwA+ii
	 M8uOrq7WZm/rcdBnB4HqHv65T4Q4REQTfPEWefcTRRNe1FnDNRnnYTAIbkjqJkoh6pG/M
	 VrSlOdOItgaDoeFI2lKhytQyr9X80IvWrdgxlHhl6MMmoeyWL/B+W41FNonHEB77HVhDh
	 Nv0nT7O0cy1EMh2mgLYFSHzg6nM8ptujhHXdD2IT+4BEHD+yQh5lQMDTOelL0gpynqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxFcLPDN;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F50606A322
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 08:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F50606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxFcLPDN
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b59dfe466bso3058783c88.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 00:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545531; x=1797150331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
        b=ZxFcLPDN1Cf+zZYPxShKwuG0dyHGPsYGqBAAZHwZdmEqdVYWsdB/TcFKpOHApXFqIz
         LyonIjTk8NW9G6x+h0In+9M+WiwUooQoQjAnxGk7cyq01hyqpBlvgIYh3IDGd1d3oaiP
         lKRDpUUwDngeG1UVGUMIrAz96Yr7fkfNhoXgpi9nJBdnn0/CEtz7WzEa44UdqUnFVSPz
         FrJKrLiH2gBsgsWqRXH2j+s2aOLr6/tH3NTLzTWbr+Ly4EMeqGEMjDtK4IvCi9lkH0aO
         TGSbESUoG43SXHKNoQlLfXUGhX3Fr3rxr9R7f5VABbIP9SdYqGFaB3E+6lVTZjTj1LmE
         dzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545531; x=1797150331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
        b=AEozZQSXisOUxI18Bf9Q9dOFGYnNIC7dFULtBB0x1efkDNGWyzd8UZInm2S8KoBe65
         5XX/eoqTMAO4LbN2eQGZF+MOBbEc/MHHm2gHNgdS+xDYXcicGZgrvi6sn0hTWSVCCAVJ
         e9i+PQcr/cjBbVkWi4sVQB74m2w/zwDCKK4JyQs8aMBQvx35611amOkKDTlD3nseiMPv
         2hl88w0zeOfod5NRv3M7QG2awthO76Tl5mKdBJbJ+UMFxzgvvackhT0oJAAmK9yyRETA
         r+qaN9MUuXKanDjVLJ96DEwk+nyLPq1/eoj6clFudEckMNdfVwOd5JEeOySdtuAWKvWw
         b56A==
X-Gm-Message-State: APuU4Z/uz9kKVHqA3fhMNk9mnfASchr2Lzd0dD2wOexaMdLQfdHMB6H9
	TW98V6RxS6Jnqnmswlnt5yeEKvfzrQx/18UB/h6odxP2qCZU3wlcLw5Q
X-Gm-Gg: AZFdTZf5m266NMKPCj6tnj6VjquhQCsQyyLDaB2xk5G3XD9BVx0pFO1et7R8WsBpOoW
	Bf48gjZTrZNfMzK4X0mUAwZaPqHxn43CNBOyz6axfCQiwFx0YUFaZzP5B5ycCj1cy1UUY0JmSLX
	q0PZPEXekvoU+ZgQIngJDZesKZWw39MkTbX5zN+2ibnRHoZRGqy+x8azhRGDVUbKB1UDkx0seEb
	aRNy0rlrIIpoAJp9MA2TXxIi9+YZc8bArN6i8D62AWvyhWnqzDMSpSI2BmS8mwm9HaIPxvjJNdd
	XFgK2pIyWuh5IvGbjjZ5eM7i44hF79nXuH1qMUeyqEznQpHfbnOJhyai8Bm2ID078atRvz8vrmL
	MPpVesj+P94Zy+lYRN3tDvCjiPnTH6zFNCZXzWkL1uUcdOdME+Rk10qJl8/s7YHg+XrawX4O8v+
	V19vYYj6u6q9PcfT3XBkQfGW7UIMVHlgrHSLyMl81BJQLMDOqkUTtlo0jm6x5gGGuyY9jHEwx/h
	CG0DcqXXtF9IEVVSj4EnK/fv2ZMMqh8OrbQz3Zl8dbIv+o+tcSnxQ9RlhJlBamdyTSGS/UkuP/w
	4skyLhGkkl84B2dm8GmoK4XyTyDdf1Go9cnLgd+0ano0asbbmxlfnE7GGQ==
X-Received: by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b5d7114b22mr6319890c88.36.1796545531135;
        Sun, 06 Dec 2026 00:25:31 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.240.170.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm23353219c88.7.2026.12.06.00.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:25:30 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pali@kernel.org,
	afd@ti.com
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>
Subject: [PATCH v3 2/2] dt-bindings: power: supply: bq27xxx: Add BQ27Z558
Date: Sun,  6 Dec 2026 13:55:01 +0530
Message-Id: <20261206082501.10506-3-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261206082501.10506-1-prachodaysutar7@gmail.com>
References: <20261206082501.10506-1-prachodaysutar7@gmail.com>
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

The TI BQ27Z558 is a single-cell fuel gauge documented in the same
Technical Reference Manual as the BQ27Z561-R2 (SLUUC54). It uses the
same standard command set and register layout as the BQ27Z561.

Add a compatible for the BQ27Z558 with "ti,bq27z561" as the fallback.

Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
 .../bindings/power/supply/bq27xxx.yaml        | 72 ++++++++++---------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
index be0f1f7292c..28b04732e08 100644
--- a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
@@ -18,40 +18,44 @@ description: |
 
 properties:
   compatible:
-    enum:
-      - ti,bq27200
-      - ti,bq27210
-      - ti,bq27500 # deprecated, use revision specific property below
-      - ti,bq27510 # deprecated, use revision specific property below
-      - ti,bq27520 # deprecated, use revision specific property below
-      - ti,bq27500-1
-      - ti,bq27510g1
-      - ti,bq27510g2
-      - ti,bq27510g3
-      - ti,bq27520g1
-      - ti,bq27520g2
-      - ti,bq27520g3
-      - ti,bq27520g4
-      - ti,bq27521
-      - ti,bq27530
-      - ti,bq27531
-      - ti,bq27541
-      - ti,bq27542
-      - ti,bq27546
-      - ti,bq27742
-      - ti,bq27545
-      - ti,bq27411
-      - ti,bq27421
-      - ti,bq27425
-      - ti,bq27426
-      - ti,bq27441
-      - ti,bq27621
-      - ti,bq27z561
-      - ti,bq27z746
-      - ti,bq28z610
-      - ti,bq28z620
-      - ti,bq34z100
-      - ti,bq78z100
+    oneOf:
+      - enum:
+          - ti,bq27200
+          - ti,bq27210
+          - ti,bq27500 # deprecated, use revision specific property below
+          - ti,bq27510 # deprecated, use revision specific property below
+          - ti,bq27520 # deprecated, use revision specific property below
+          - ti,bq27500-1
+          - ti,bq27510g1
+          - ti,bq27510g2
+          - ti,bq27510g3
+          - ti,bq27520g1
+          - ti,bq27520g2
+          - ti,bq27520g3
+          - ti,bq27520g4
+          - ti,bq27521
+          - ti,bq27530
+          - ti,bq27531
+          - ti,bq27541
+          - ti,bq27542
+          - ti,bq27546
+          - ti,bq27742
+          - ti,bq27545
+          - ti,bq27411
+          - ti,bq27421
+          - ti,bq27425
+          - ti,bq27426
+          - ti,bq27441
+          - ti,bq27621
+          - ti,bq27z561
+          - ti,bq27z746
+          - ti,bq28z610
+          - ti,bq28z620
+          - ti,bq34z100
+          - ti,bq78z100
+      - items:
+          - const: ti,bq27z558
+          - const: ti,bq27z561
 
   reg:
     maxItems: 1
-- 
2.25.1

