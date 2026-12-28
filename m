Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469691;
	b=Dqo2cFvf6v2AISOKSczxMiyhPsad70EviTtM7SKjMmEhx6v40aVgaMnU+/fIEoEnWrPt
	 szCuPG20KArpexS5283uhEKUcQe5fEUQ57s+HcmAwowIM+nxYoTsN5sjcpm/a6+E1s2UW
	 WXP6FoVoYtTLZd+sSDABQ9pb5sRNtX/55amAhdo6XNC3/trwnwOPg1G5R7GeWBjfTT3SN
	 KSPxUBsWv0eu1GBHrQ1Se5HQQJuOASPBs6WMIY1am7FK628q9eqTJMsVHU1bXJJg3fGNE
	 jFD0WQSwP/FkPW0gvg8KVCjyhFBWqBfkvS7xE5mn11kh2DH1je6kPdBCDBCQqSLOmDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
	b=vt++bGftS1WUhQZzFdMfsgjCRvS0TlQ+zOKw2tvOgcvAGLd7UrR1oanumvs+7k1psqe2
	 8QWYL6En6NvKQ8A1ZXJQojlqBSfr0TQ8K1c+U2VdC6jW1YghdWnYyc24XI0TNhzLdRXAs
	 d6rHu8yeWqYbmzsrtSvGldO1FsINSBpj9vyh1EWoi3BYFjk+7OcY4fyFfOeeK61j28gjJ
	 NRgUPCVtEaMdddiF5aEUFtMVKY4yJcf+hrfqyb+w6EtkTnns2vZCC3BF1gF0UGFkPwdKo
	 MjzYurFEu4ovulUUyLnY9pXEA6CmdmCY9uAV6uCNMgUDGbQHeLeqAE7fQqQCI14384g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbiU2fYp;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BA2606A685
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 14:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BA2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbiU2fYp
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so1824936a91.2
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469691; x=1799074491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=mbiU2fYpS6EQZUvfbN8pCch4QEM3FFxF1qUMSAALyas9pGO8BxcC5IdqsE78BpiTy3
         4HOhx8iRggNQqTn6GVkwykNcmdKyPITYMVMPiKeIfG9XQlDN30Kzul56uPe/BGf0MwGK
         kbO0SgZAWayBeHArFN29Jys4sJJdheIzsBW+OvrjTCrNqz2/+j5LOWxjOxCT5BmYGLKy
         z2emAXHE7HV7ocVqbDCKKlNq/f/2ITPApWNL0BU7FFrCT8bQw/EQJ1UjfiFRn9NsX/YS
         2AbbgwJzVIhZiLxB6Fbz2Oa/glvi2SRCL+ARPC/308rsGekTBQIwzEREctJ1JlvQT/S7
         lpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469691; x=1799074491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=Q8UeOXtd7dUdT4ssVCEa09eO9jDkxO9AXVaXtL3fcm9v9iJGLc73sAMI427kLshAqk
         iRoNhMC5NJd5LC9HDWozlPhtVHkQOJiqJC9/AHRVQGtbg0JXsnJU2laT3iQACe6QcNcX
         Iovkt1N8s2NDhwuuioskefR3ZehbUDxY1Zp1SLGRNCjwpYWFWQF5DAlT53jHsbFFXC6r
         N/vUBRp4vtGTyCoym2Ggy1maSQrfxg7v3kslE5W/ZlokWMqYzWXk2bqYrq/SfFjOJfGi
         jYUmyYyfgEW78UckKrTes/fYFCDhqqo/w0HAZUx82uZXBhhM3mGw6VgNIF0lX1la4OZe
         Pvtw==
X-Forwarded-Encrypted: i=1; AL+hErFwAAsXZqbcHLJujigo672STGZCoaML5CjUdsgLGvKxW+xIn4BxoQ37hjquidQ154koP2ldbokbfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdUkZ1pEjUcVoeblpAoKAmQjpIpO/bFRh7G6JmKWhS1cW+obkp
	WR4wr3suYj49joFaBBlL+bK9iQvxJu2I3fNiectraNwRyYAD+e/uvVsE
X-Gm-Gg: AZFdTZfGbpCAJnSnEm6AdG83QULfqdLWBs1AyFs0QEx75Yg68d4oV46/h56iHlOMuLr
	W7BYT98aQb56oGMPX9z71JWHDY37+s00lfwP/8KIJkJ+7BLS3pbNvYFfa8c7oLpOZmfi+Bsbk+x
	xAO1EhLq2b5dIv1vPjhl5zDovh50foEzuPlSNxszRB/dnYGiYJJubvjrS0KTLOiZxSsLCNW3KWb
	arM17fl6nwy3zyZqoE9c9JtXHlviOAldc1MP1ETlse7iLAJjIIHkXhHmqMy0H8HuLN62+q7S1TD
	JPpmzptbd8vwGbe/ObZUmPtCNWIBPLxJ4DDZPlWrAuy1HzmBcNNq2DTswdNdf0hkFZK8yZhy/92
	M6CKKr914p9P2WlxKmdmBe5Udwhx1u/jA6dBtVCmfzCoF9qiGDJPR1m19oP3b9486+iTQjFwWT8
	H5p3TXXzx+C8ljPhE94GfVZYsM7udHVM95x/LgOpMjDKfNZNm4QubrjV/auc/cIsfjuxJk9EE4f
	v5NvSubGKCyQvQ5111GS2jgcHz9bvKouHaorJ6IMXV6kBYNuAGNFHOGcbP0lwLg5uG6zabWbuFz
	eLotb6uH6w7Z5g3L64eXe+23coX9UTmryBr0tfX8uy+A27SqIfLwYtW7yJ+VwXkwHU1Pjxg=
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id 98e67ed59e1d1-3bbcdfa16d1mr15003933a91.43.1798469690575;
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Mon, 28 Dec 2026 22:54:31 +0800
Message-ID: <20261228145434.47765-1-duge1256@gmail.com>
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

This series adds polling temperature monitoring for the SpacemiT K3 SoC.
The thermal and hwmon interfaces report temperatures for the SoC, VPU,
GPU and four CPU clusters.

The series depends on the K3 eFuse v4 series [1] for the primary and
backup voltage reference calibration cells.

I tested this series on a K3 COM260 Kit with the SoC information
patches applied. Both trim cells read as zero, so the driver used the
default calibration. All seven channels reported temperatures through
thermal and hwmon. Temperatures rose under CPU load and fell after
the load stopped.

Changes since the RFC [2]:
- Enable auto-zero and select temperature output before enabling TSEN.
- Explain the interrupt mask polarity, how to clear pending interrupts
  and why the driver waits after switching channels.
- Specify the interrupt trigger type in the binding example.
- Match the binding property order to k3.dtsi.
- Inherit the interrupt parent from the SoC node in k3.dtsi.
- Carry over the RFC Tested-by tags for the DTS patch only, as the
  driver initialization sequence has changed.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://lore.kernel.org/all/20261204142313.137015-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  83 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  50 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 234 ++++++++++++++++++
 6 files changed, 385 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0

