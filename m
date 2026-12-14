Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235922;
	b=lBfemNO1lkNBZwLAeXFsPF2sr+hd+MDP8g6d7HodIMZc9Tj7zzWRcUaWgDi9HsUaOQTe
	 fZOvsXL3RO9wcXpc2rvlKjpmZ8NSwoyAckKjRubHtWFg5J8m9KNGDccs1jlcbmk/AADO1
	 gAWbr6MjNV+fh/AnYRverlVKRTnOCXdUqOZ2DqyBWFjnHrpHCxowMbVMMVse6lVRrHpGc
	 FkEF9WBTLR7kTv/WjuE0rCq+1w/EQPjRMhBWAtRuIvGSnVo3i/US/3QcvKIpN0UW4/HJN
	 n+vBLrZxqugW6Z3UdCZeld/6Dq38dEnAf1rRNDxaPQN9oL/44H6jiQhNVtmFYiwEGOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/56q+2yIHTUULCBZW5GI28urSXjQCKqWQ71D/84tYnE=;
	b=ipO3GGrEgNORaFMzgDOkCf6kkMkdcCFrWE8JCxPUuT4ihdSdbzo2d3yg/eiHYxHznNzW
	 L6e/lws+IXYVPie2Nd4HF27v+usJw03IHcYob5L0sHSoJgB/8A8cUcn04oL4Q9wTYeqqW
	 6A+vB2T9ZRACqE0b8uTzhfV6xJ56bzf+UdV+2wTw0XGmXNuliU1x7GR1VbloLYuFzSdkg
	 pHefNI/Vm3517GnYyuaqLeyVuRLGAyZj9o67eMJFLIUG0lBFuBMQ/GFvHPr/61PwRw7Jk
	 mwltMUkDwO47Rs5x/28t0FD+JXbTPz6ZxH7tF2sh7pXRz3CGtd24EVMJQUdPjrMNJzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1iKi1+B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7DC606A33E;
	Mon, 14 Dec 2026 08:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1iKi1+B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235922;
	b=vLpJCaWWK/Pl/88lOiuYxDLL5go7V0Bc0Zd521lPilCppGFeegwg95i9u5Ogg5PD38RC
	 0GanlCFECuBvTTa5UCB/JNc4RO/jlaFLdIVN2VKajjUiDFJxxIA7SfHZbQcg/F0qxoEMG
	 Bq6HSmuwBqt0hpQKxfHD6neQo6q45FEy0RanWPMJtiJkCLaofwSJbh4xnLk4ZnRmJtnMg
	 EVxR2xAsHviimcCXli3YbiEst+vcyAaYxvkBbLxOsrsoarJlo2b27Kw87bLNVOu1evAiS
	 4D4z0JqP0jfutV6vD1dHMNyi64V9h6wFXykXesPQmgBCcWI67EIpszQFKiR+a53GGjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/56q+2yIHTUULCBZW5GI28urSXjQCKqWQ71D/84tYnE=;
	b=iwmbobxk63GhV0258eZcHdqIJePSVCZDxVN5uUrj84HRlp3Zu1ljMQ+rysjUyqtKnqEe
	 tQuTLqnG3+JrsJ8m4PxbBMR84qBw9TBoR8u6w9bfDPz+hqqJu1v4KvcTeF2oONGZ2FgJF
	 dIOtPLeACYvzhKAZ46bMpdao3cv/F6vGQwa8SUWk6j7NX+WEDiHPQSdggmzCuter/ArM3
	 IxSgA9dSfyjZPuDIInHQQ6yM1cveMIBsw/2g88yAlbs38EB8DnD2NgbnDLZj7lW7QQmqz
	 hAAYV4ZXtm0G+AYyY975wKUS50AfTeQBJef+RaU+4IJmIz7mj/2suGuiViXC9nxtbTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD8F11F01565;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235922;
	bh=/56q+2yIHTUULCBZW5GI28urSXjQCKqWQ71D/84tYnE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q1iKi1+BjO7/No6xr+VL8vdXsDPdghYBAK99kpMt4GOh2GNKUeBuWCi0HpW1N31u1
	 eoJUiaaTpuKu5ThcT++jEB2Ok7bxQUpoLToozbgQ2Qz4z4rKNj19yUsZFurvlURGGe
	 5K5tD5/RAL2s7p+J7ugwf2wReCrXP+9qPKTr/OZB6IAlzAalORAPY9a7kj2xTgoC9y
	 nLs2emH8q5Op2zk447eo1i1OkPY6GSRU7kFhWwuqZtyOtOZl9tuQSG8zK5tX8BSeeg
	 z565uBQk01Nkz6pDBk4w311ydCQm4fmGGQoUuaL/nafLJfeEH/8V3Um8gjgVev1m3P
	 WFI44XIvLMIHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C94A53A7C;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 14 Dec 2026 09:11:53 +0100
Subject: [PATCH v2 3/8] platform/surface: aggregator_registry: Add base
 thermal sensors for Surface Book 3
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-surface-sb3-dptf-v2-3-7d845d21032c@schellhasconsulting.de>
References: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
In-Reply-To: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Maximilian Luz <luzmaximilian@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
 Ivor Wanders <ivor@iwanders.net>
Cc: platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235919; l=2299;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=JupYrAal7knWx9EgCi3PIOR/tHJidD/ITHGikygHlIw=;
 b=e2HR6OlTSsyn4UwxjfOifpY+6TPh5uigw6R+ra9lBFBPPn7FREJueAV2cUIxHyrG0AcmPoBDC
 vrhSMdE7bC2AlY2axHc+fwESrCjpfrwU4d7a3poxwbb0I4mGk0azuo7
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The Surface Book 3 base provides a second set of thermal sensors on the
KIP target. Add the node below the base hub, like the other base
devices, so that it is removed when the clipboard is detached and added
again on attach, and so that surface_temp can bind to it.

On Windows, the skin temperature of the base (I_VTS1 on KIP) is the
input of the power management loop that limits the dGPU.

Tested on a Surface Book 3 (15", i7-1065G7) by registering the same node
below the base hub from an out-of-tree module, together with the
surface_temp match entry from the previous patch: a second
surface_thermal hwmon device appears with the nine base sensors. Both
hwmon devices report the same sensor names, as provided by the EC; they
can be told apart by their device path.

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 drivers/platform/surface/surface_aggregator_registry.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 606615047..9bfe40b8c 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -95,6 +95,12 @@ static const struct software_node ssam_node_tmp_sensors = {
 	.parent = &ssam_node_root,
 };
 
+/* Thermal sensors of the Surface Book 3 base (KIP). */
+static const struct software_node ssam_node_tmp_sensors_sb3base = {
+	.name = "ssam:01:03:02:00:02",
+	.parent = &ssam_node_hub_base,
+};
+
 /* Fan speed function. */
 static const struct software_node ssam_node_fan_speed = {
 	.name = "ssam:01:05:01:01:01",
@@ -242,6 +248,7 @@ static const struct software_node *ssam_node_group_sb3[] = {
 	&ssam_node_bat_sb3base,
 	&ssam_node_tmp_perf_profile,
 	&ssam_node_tmp_sensors,
+	&ssam_node_tmp_sensors_sb3base,
 	&ssam_node_bas_dtx,
 	&ssam_node_hid_base_keyboard,
 	&ssam_node_hid_base_touchpad,

-- 
2.43.0


