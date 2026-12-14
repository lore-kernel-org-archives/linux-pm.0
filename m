Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253873;
	b=BypY1+ARWnslJnhaEOPsChSACx0Nod1nqdJ6cyGYGTidkCh1QPqP7JsSh2FnGovkhurB
	 r0wLfNVe1x912lCTj36VN3z1y/2L8pc8Ol0GN7HelvML1HkYyvQUSFVNoc61PNAmeONSQ
	 AtXcAFTm7A8qIuEk7YbfubYD+8DXMUleBXl2ZJ6xppPHwM8y2LaYvz7qGHXioW/JUVliA
	 nFfI9uD7d8Dw9qNukSuS0cxiP+anTASQD8Yx3bsTyL/cev2OnGIXSASKZBRSwGw4mIRRP
	 5+SAEEPd+br3CURGykHHutLxhnMQGxj8b1X6404r2Lxe3v2vDJGizSSSAD6ep8F0n4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253873;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YxHMUSQXS8fQRBRQmNkWY4pUv2mNcCSdGiJ17gDRmCo=;
	b=xH32mOcZpudwznR5a/4L7uJKjnzmzB2OcRxWi+vO9zVG/AKFZFeOB3y0fiuLjtblM0Xa
	 8zeuQljZRdf/xxa+zIb1slFk7WES0eiI+5Va/waHAy6z5iGJ5ywXdil4RCa4P5KOYp7yh
	 Uw6Fcr9qJgfwlGbjjCVGGzf3IlHioj5n3tXIPVLb5EOPBLuM5fIEntOfUC5eWYyfM4xeX
	 9cYcJBu8H9OdACYheWRLjrbjtrcCQaiTEBOmvs1vKQU1WCYNSpEff/RF/Mx1RXmf1kwxM
	 K2Xq+PG5JFHyjqRS7JthQJumxkK92W7fY/luJk133tBdtQ4F7CQnNH9ZqrcS1kDA1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Lt6CaWys;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C34DF606A327;
	Mon, 14 Dec 2026 13:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Lt6CaWys
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D9574143D;
	Mon, 14 Dec 2026 05:11:08 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E26473F632;
	Mon, 14 Dec 2026 05:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253871; bh=r8u2LUGZMoW5DyfS8KXcKR4a7suYUtwaC/AACghEGFw=;
	h=From:To:Cc:Subject:Date:From;
	b=Lt6CaWysOzwgD0nOZ0leMXJPMxRI5RLATNWAEGK+V3iO/2npUuI/X8LfJGE9rFXYy
	 lAnMR4vmRfGyTV5wwEuHN/7VEDVItzjp0dd/U6pzlZ/u0zaXxehpMkL0bjgxRYCI0c
	 3dpFB5fR0j0RXBdbD06ryt6sJ9Gno7uJLnoa3prU=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: sudeep.holla@arm.com,
	james.quinlan@broadcom.com,
	f.fainelli@gmail.com,
	vincent.guittot@linaro.org,
	etienne.carriere@st.com,
	peng.fan@oss.nxp.com,
	michal.simek@amd.com,
	quic_sibis@quicinc.com,
	dan.carpenter@linaro.org,
	d-gole@ti.com,
	souvik.chakravarty@arm.com,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v11 00/14] Add support for SCMIv4.0 Powercap Extensions
Date: Mon, 14 Dec 2026 13:10:38 +0000
Message-Id: <20261214131052.272954-1-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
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

Hi all,

This is v11 of the SCMIv4.0 Powercap extension series.

I have taken over this series from Cristian and extended it with the
additional powercap driver support needed for control-type enable/disable,
MAI reporting and configuration, multi-instance synthetic roots, and
synthetic root operations. While most of this version's changes are contained
within the existing patches, I have added a new patch to the beginning of
the series to address an issue reported by Sashiko regarding Poewrcap Zone
storage. Although an existing issue, it was identified during testing of the
patch that creates a synthetic parent node for multi-instance [12/14].

The review identified that powercap zones embed struct powercap_zone, and
their release is tied to the powercap class device lifetime. Userspace can
keep sysfs/kobject references open after powercap_unregister_zone() returns,
so devm-managed SCMI root and zone storage can be freed before the final
powercap release callback runs. V11 allocates the SCMI root and zone storage
explicitly and keeps it alive with kref until all registered zones have
actually released.

Besides the inclusion of Cristian's review comment suggesting cleanup.h use
in the control-type callbacks, the rest of the v11 changes are mostly Sashiko
review-driven fixes for v10:
control-type probe/remove race handling, corrected interval validation
semantics, moved CPC validation to the patch that introduces CPC enumeration,
firmware CPL IDs for CAI get/set, version-specific measurement notification
validation, MAI validation fixes, and synthetic-root probe/remove race handling.

SCMIv4.0 introduces support for multiple Concurrent Power Limits (CPLs),
new CAI/MAI handling, extended notification payloads, and additional
FastChannel support in the Powercap protocol. This series adds the protocol
support and joins those capabilities to the ARM SCMI powercap driver.

The original version of the series is explained below:

SCMIv4.0 [1] introduces some new features and commands into the Powercap
protocol. In a nutshell, such protocol changes add support for:

 - setting multiple powercap limit/interval constraints for each SCMI
   powercap domain which supports multiple Concurrent Power Limit
 - enabling more Powercap commands to use Fastchannels mechanism
 - adding multiple constraints support to the existing notifications

After a bit of needed updates in the SCMI core this series adds:

- support for the idea of optional multiple Concurrent Power Limit (CPLs)
- support for the new FCs
- support for extended notifications
- enable usage of such multiple constraint in the ARM SCMI Powercap driver

Based on v7.4-rc6 and tested on single and multi-instance scenarios on an
emulated setup.

Thanks,
Phil

---
V10->V11
- added powercap zone lifetime fix using explicit allocation and kref
- moved SCMI powercap root and zone storage outside devres
- kept registered powercap zone storage alive until release callbacks run
- added cleanup.h use to control-type enable callbacks
- protected control-type operations against probe/remove registration races
- moved CPC descriptor validation into the SCMIv4.0 basic support patch
- updated interval validation to treat missing CAI/PAI bounds as not reported
- kept interval configurability only when both interval bounds are reported
- updated SCMIv4.0 FC patch title/message to mention CAI transfer support
- used firmware CPL identifiers for CAI get/set paths
- removed CPC validation changes from the notifications patch
- kept zero-threshold measurement notification rejection for pre-v3 protocols
- made measurement notification payload size validation protocol-version
  specific
- updated measurements threshold documentation for v3+ MAI notifications
- moved MAI validation after domain name population
- added protocol-version and monitoring checks to MAI get/set
- fixed MAI kernel-doc typo and continuation line
- extended synthetic-root lifetime handling to the kref model
- fixed synthetic-root registered_zones sizing and unregister ordering
- added ready/removing gating for synthetic-root enabled callbacks
- allocated synthetic-root enable state by pr->num_zones
- skipped non-monitoring children in synthetic root power reads
- returned -ENODATA when no synthetic root child can be measured

Cristian Marussi (5):
  firmware: arm_scmi: Add SCMIv4.0 Powercap basic support
  firmware: arm_scmi: Add SCMIv4.0 Powercap CAI and FCs support
  firmware: arm_scmi: Add SCMIV4.0 Powercap notifications support
  include: trace: Add new parameter to trace_scmi_fc_call
  powercap: arm_scmi: Enable multiple constraints support

Philip Radford (9):
  powercap: arm_scmi: Manage zone memory outside devres
  powercap: Add enable disable control-type
  firmware: arm_scmi: Add an optional custom parameter to fastchannel
    helpers
  firmware: arm_scmi: Refactor powercap domain layout
  firmware: arm_scmi: Extend powercap report to include MAI
  firmware: arm_scmi: add Powercap MAI get/set support
  powercap: arm_scmi: Create synthetic parent node for multi-instance
  powercap: arm_scmi: Add get_power_uw to synthetic node
  powercap: arm_scmi: Synthetic zone enable/disable

 drivers/firmware/arm_scmi/driver.c    |   12 +-
 drivers/firmware/arm_scmi/perf.c      |   16 +-
 drivers/firmware/arm_scmi/powercap.c  | 1061 ++++++++++++++++++++-----
 drivers/firmware/arm_scmi/protocols.h |    2 +-
 drivers/powercap/arm_scmi_powercap.c  |  546 +++++++++++--
 include/linux/scmi_protocol.h         |   99 ++-
 include/trace/events/scmi.h           |   12 +-
 7 files changed, 1458 insertions(+), 290 deletions(-)

--
2.34.1

